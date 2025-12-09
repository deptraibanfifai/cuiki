<?php

namespace Database\Seeders;

use App\Models\{Banner, Brand, Comment, Order, OrderItem, Post, PostCategory, Product, ProductCategory, User};
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // 1) Admin cố định
        $adminEmail = 'admin@gmail.com';
        User::firstOrCreate([ 'email' => $adminEmail, ], [ 'name' => 'Quản trị viên', 'password' => Hash::make('123456'), 'role' => 'admin', ]);

        // 2) Users random
        $users = User::factory()->count(5)->create();

        // 3) Categories theo cây (dùng factory state)
        $leafCategories = $this->seedProductCategoriesByFactory();

        // 4) Brands fixed list nhưng tạo bằng factory
        $brands = $this->seedBrandsByFactory();

        // // 5) Products random + gán FK random
        // Product::factory()
        //     ->count(16)
        //     ->make()
        //     ->each(function ($product) use ($leafCategories, $brands) {
        //         $product->product_category_id = $leafCategories->random()->id;
        //         $product->brand_id = $brands->random()->id;
        //         $product->save();
        //     });

        // 6) Post categories fixed list bằng factory
        $postCategories = PostCategory::factory()
            ->sequence(
                ['name' => 'Tin tức', 'slug' => 'tin-tuc', 'description' => 'Cập nhật thông tin mới nhất về văn phòng phẩm'],
                ['name' => 'Khuyến mãi', 'slug' => 'khuyen-mai', 'description' => 'Những ưu đãi hấp dẫn dành cho khách hàng'],
            )
            ->count(2)
            ->create();

        // 7) Banners fixed list bằng factory sequence
        Banner::factory()
            ->sequence(
                [
                    'title' => 'Khuyến mãi mùa hè - Giảm giá lên đến 50%',
                    'image' => 'banners/1.webp',
                    'url' => 'https://hotrolaptrinh.github.io/',
                    'sort_order' => 1,
                    'is_active' => true,
                    'is_small' => false,
                ],
                [
                    'title' => 'Sản phẩm mới - Bộ sưu tập văn phòng phẩm 2024',
                    'image' => 'banners/2.webp',
                    'url' => 'https://hotrolaptrinh.github.io/',
                    'sort_order' => 2,
                    'is_active' => true,
                    'is_small' => false,
                ],
                [
                    'title' => 'Mua 1 tặng 1 - Ưu đãi đặc biệt cho khách hàng thân thiết',
                    'image' => 'banners/3.webp',
                    'url' => 'https://hotrolaptrinh.github.io/',
                    'sort_order' => 3,
                    'is_active' => true,
                    'is_small' => false,
                ],
            )
            ->count(3)
            ->create();

        // // 8) Posts random
        // Post::factory()
        //     ->count(8)
        //     ->for($postCategories->random(), 'category') // nếu relation tên category()
        //     ->create();

        // 9) Comments random bằng factory (xem factory mẫu dưới)
        // Comment::factory()->count(10)->create();

        // 10) Order demo bằng factory (xem factory mẫu dưới)
        // $order = Order::factory()
        //     ->paid()
        //     ->for($users->first(), 'user')
        //     ->create();

        // items + total
        // $productsDemo = Product::inRandomOrder()->take(3)->get();
        // $total = 0;
        // foreach ($productsDemo as $p) {
        //     $qty = rand(1,3);
        //     OrderItem::factory()->create([
        //         'order_id' => $order->id,
        //         'product_id' => $p->id,
        //         'quantity' => $qty,
        //         'price' => $p->price,
        //     ]);
        //     $total += $p->price * $qty;
        // }
        // $order->update(['total_amount' => $total]);
    }

    private function seedBrandsByFactory()
    {
        $arrs = [
            ['name'=>'CECI', 'description'=>''],
            ['name'=>'WEEKEND MAX MARA', 'description'=>''],
            ['name'=>'MLB', 'description'=>''],
            ['name'=>'ON RUBI', 'description'=>''],
            ['name'=>'Pandora', 'description'=>''],
            ['name'=>'The Little Owl', 'description'=>''],
            ['name'=>'OEM', 'description'=>''],
        ];

        return Brand::factory()
            ->count(count($arrs))
            ->sequence(fn($sequence) => [
                'name' => $arrs[$sequence->index]['name'],
                'slug' => Str::slug($arrs[$sequence->index]['name']),
                'description' => $arrs[$sequence->index]['description'],
                'website' => '#',
                'logo' => 'brands/200.png',
            ])
            ->create();
    }

private function seedProductCategoriesByFactory()
{
    $root = ProductCategory::factory()->count(4)->sequence(
        ['name'=>'Quà tặng', 'slug'=>'qua-tang','description'=>'...', 'depth'=>1],
        ['name'=>'Trang điểm', 'slug'=>'trang-diem','description'=>'...', 'depth'=>1],
        ['name'=>'Phụ kiện', 'slug'=>'phu-kien','description'=>'...', 'depth'=>1],
        ['name'=>'Trang trí', 'slug'=>'trang-tri','description'=>'...', 'depth'=>1],
    )->create();

    $lvl2 = collect([
        $root[0]->children()->saveMany(
            ProductCategory::factory()->count(3)->sequence(
                ['name'=>'Quà yêu thương','slug'=>'qua-yeu-thuong','depth'=>2],
                ['name'=>'Hoa','slug'=>'hoa','depth'=>2],
                ['name'=>'Phụ kiện gói quà','slug'=>'phu-kien-goi-qua','depth'=>2],
            )->make()
        ),

        $root[2]->children()->saveMany(
            ProductCategory::factory()->count(3)->sequence(
                ['name'=>'Trang sức','slug'=>'trang-suc','depth'=>2],
                ['name'=>'Phụ kiện tóc','slug'=>'phu-kien-toc','depth'=>2],
                ['name'=>'Mũ nón','slug'=>'mu-non','depth'=>2],
            )->make()
        ),

        $root[3]->children()->saveMany(
            ProductCategory::factory()->count(2)->sequence(
                ['name'=>'Đèn led/đèn ngủ','slug'=>'den-led','depth'=>2],
                ['name'=>'Chuông gió','slug'=>'chuong-gio','depth'=>2],
            )->make()
        ),
    ])->flatten();

    $leaves = collect();

    $phuKienGoiQua = $lvl2->firstWhere('slug','phu-kien-goi-qua');
    $leaves = $leaves->merge(
        $phuKienGoiQua->children()->saveMany(
            ProductCategory::factory()->count(2)->sequence(
                ['name'=>'Hộp quà','slug'=>'hop-qua','depth'=>3],
                ['name'=>'Thiệp xinh','slug'=>'thiep','depth'=>3],
            )->make()
        )
    );

    return $leaves->values();
}
}
