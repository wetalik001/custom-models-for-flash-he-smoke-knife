    #include <amxmodx>
#include <fakemeta>

#define PLUGIN "Knife Menu"
#define VERSION "0.1"
#define AUTHOR "weta"

#define KNIFE_DEFAULT 0
#define KNIFE_KUNAI   1
#define KNIFE_TEST 2
#define FLASH_TEST 3
#define SMOKE_TEST 4

new g_knife[33]

new const V_KUNAI_KNIFE[] = "models/knife_menu/v_kunai2_i.mdl"
new const V_TEST_KNIFE[] = "models/knife_menu/v_commer.mdl"
new const V_FLASH_TEST[] = "models/knife_menu/v_commerflash.mdl"
new const V_SMOKE_TEST[] = "models/knife_menu/v_commersmoke.mdl"
public plugin_precache()
{
    precache_model(V_KUNAI_KNIFE)
    precache_model(V_TEST_KNIFE)
    precache_model(V_FLASH_TEST)
    precache_model(V_SMOKE_TEST)
}

public plugin_init()
{
    register_plugin(PLUGIN, VERSION, AUTHOR)

    register_clcmd("say /knife", "cmd_knife_menu")
    register_clcmd("say_team /knife", "cmd_knife_menu")

    register_event("CurWeapon", "Event_CurWeapon", "be", "1=1")
}

public cmd_knife_menu(id)
{
    new menu = menu_create("Выбор скина ножа:", "knife_menu_handler")

    menu_additem(menu, "Обычный нож")
    menu_additem(menu, "Kunai")
    menu_additem(menu, "Commer set(flash, smoke)")

    menu_display(id, menu)

    return PLUGIN_HANDLED
}

public knife_menu_handler(id, menu, item)
{
    if (item == MENU_EXIT)
    {
        menu_destroy(menu)
        return PLUGIN_HANDLED
    }

    switch (item)
    {
        case 0:
        {
            g_knife[id] = KNIFE_DEFAULT
            client_print(id, print_chat, "[Knife] Вы выбрали обычный нож.")
        }
        case 1:
        {
            g_knife[id] = KNIFE_KUNAI
            client_print(id, print_chat, "[Knife] Вы выбрали Kunai.")
        }
        case 2:
        {
            g_knife[id] = KNIFE_TEST
            client_print(id, print_chat, "[Knife] Вы выбрали Commer set(Flash, Smoke)")
        }
    }

    ApplyWeaponModel(id)

    menu_destroy(menu)
    return PLUGIN_HANDLED
}

public Event_CurWeapon(id)
{
    if (!is_user_alive(id))
        return
     ApplyWeaponModel(id)  
}

public ApplyWeaponModel(id)
{
    if (!is_user_alive(id))
        return

    new weapon = get_user_weapon(id)

    switch (g_knife[id])
    {
        case KNIFE_DEFAULT:
        {
            if (weapon == CSW_KNIFE)
            {
                set_pev(id, pev_viewmodel2, "models/v_knife.mdl")
                set_pev(id, pev_weaponmodel2, "models/p_knife.mdl")
            }
        }

        case KNIFE_KUNAI:
        {
            if (weapon == CSW_KNIFE)
            {
                set_pev(id, pev_viewmodel2, V_KUNAI_KNIFE)
            }
        }

        case KNIFE_TEST:
        {
            if (weapon == CSW_KNIFE)
            {
                set_pev(id, pev_viewmodel2, V_TEST_KNIFE)
            }
            else if (weapon == CSW_FLASHBANG)
            {
                set_pev(id, pev_viewmodel2, V_FLASH_TEST)
            }
            else if (weapon == CSW_SMOKEGRENADE)
            {
                set_pev(id, pev_viewmodel2, V_SMOKE_TEST)
            }
            
        }
    }
}