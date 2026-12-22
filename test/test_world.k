import std;
import physics from "..";

fn test_world_lifetime() {
    let world = physics::create_world();
    assert(physics::is_valid(world));
    let body = physics::create_body(world, physics::BodyDef { body_type: physics::DYNAMIC, .. });
    assert(physics::is_valid(body));
    let ball = physics::Sphere { center: float3 { 0.0, 0.0, 0.0 }, radius: 0.25 };
    let shape = physics::create_sphere_shape(body, physics::ShapeDef {}, ball);
    assert(physics::is_valid(shape) && physics::mass(body) > 0.0);
    assert(physics::position(body).y == 0.0);
    for _ in 60 { physics::step(world, 1.0 / 60.0, 4); }
    let y = physics::position(body).y;
    assert(y < -4.9 && y > -5.1);
    physics::destroy(world);
    assert(!physics::is_valid(world));
    assert(!physics::is_valid(body));
    assert(!physics::is_valid(shape));
    let replacement = physics::create_world();
    assert(physics::is_valid(replacement));
    assert(!physics::is_valid(world));
    physics::destroy(replacement);
}
