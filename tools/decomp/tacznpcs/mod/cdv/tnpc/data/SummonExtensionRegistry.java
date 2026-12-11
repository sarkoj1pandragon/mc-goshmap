/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.mojang.brigadier.CommandDispatcher
 *  com.mojang.brigadier.arguments.ArgumentType
 *  com.mojang.brigadier.builder.RequiredArgumentBuilder
 *  com.mojang.brigadier.suggestion.SuggestionsBuilder
 *  com.mojang.brigadier.tree.CommandNode
 *  net.minecraft.commands.Commands
 *  net.minecraft.commands.SharedSuggestionProvider
 *  net.minecraft.commands.arguments.CompoundTagArgument
 *  net.minecraftforge.event.RegisterCommandsEvent
 *  net.minecraftforge.eventbus.api.SubscribeEvent
 *  net.minecraftforge.fml.common.Mod$EventBusSubscriber
 */
package mod.cdv.tnpc.data;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.ArgumentType;
import com.mojang.brigadier.builder.RequiredArgumentBuilder;
import com.mojang.brigadier.suggestion.SuggestionsBuilder;
import com.mojang.brigadier.tree.CommandNode;
import mod.cdv.tnpc.data.TemplateDataManager;
import net.minecraft.commands.Commands;
import net.minecraft.commands.SharedSuggestionProvider;
import net.minecraft.commands.arguments.CompoundTagArgument;
import net.minecraftforge.event.RegisterCommandsEvent;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;

@Mod.EventBusSubscriber
public class SummonExtensionRegistry {
    @SubscribeEvent
    public static void onRegisterCommands(RegisterCommandsEvent event) {
        CommandDispatcher dispatcher = event.getDispatcher();
        CommandNode summonNode = dispatcher.getRoot().getChild("summon");
        if (summonNode == null) {
            return;
        }
        CommandNode entityNode = summonNode.getChild("entity");
        if (entityNode == null) {
            return;
        }
        CommandNode posNode = entityNode.getChild("pos");
        if (posNode == null) {
            return;
        }
        CommandNode oldNbtNode = posNode.getChild("nbt");
        if (oldNbtNode == null) {
            return;
        }
        posNode.getChildren().remove(oldNbtNode);
        posNode.getChildren().removeIf(node -> node.getName().equals("nbt"));
        RequiredArgumentBuilder newNbtBuilder = (RequiredArgumentBuilder)Commands.m_82129_((String)"nbt", (ArgumentType)CompoundTagArgument.m_87657_()).suggests((context, builder) -> {
            String input = context.getInput();
            if (input.contains("tacznpcs:npc")) {
                return SharedSuggestionProvider.m_82981_(TemplateDataManager.TEMPLATES.keySet().stream().map(name -> "{template:\"" + name + "\"}"), (SuggestionsBuilder)builder);
            }
            return builder.buildFuture();
        }).executes(oldNbtNode.getCommand());
        if (oldNbtNode.getRedirect() != null) {
            newNbtBuilder.forward(oldNbtNode.getRedirect(), oldNbtNode.getRedirectModifier(), oldNbtNode.isFork());
        }
        posNode.addChild((CommandNode)newNbtBuilder.build());
    }
}

