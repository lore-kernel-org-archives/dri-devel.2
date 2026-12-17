Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8079B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=vOdrXoTw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E738D112E7E;
	Thu, 17 Dec 2026 09:32:58 +0000 (UTC)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F27FF112E7E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:32:52 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217093251euoutp0280bb39ba37a7714056a560e6074ea0c3~yALNSr_Vz0491304913euoutp02N
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:32:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261217093251euoutp0280bb39ba37a7714056a560e6074ea0c3~yALNSr_Vz0491304913euoutp02N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797499971;
 bh=4l9hFpdO/Yq4hk42ukm2xoIJfUk4m4QQWNyIVw2N81k=;
 h=Date:Subject:To:From:In-Reply-To:References:From;
 b=vOdrXoTwnOZG+MoM1wz3qoESsZdl/+IfQ+0RVT3maHg95SW0/eEvxdvPPNuWK5km8
 asDqXDbes3X7aAAjdJjZWOg3hakynzDknDwbeIvLkpwgcaJ+58dyi5Xz3/AaU2AJ/1
 QESIXceRUkiMdLRUzVq+yhhOkDqXD80nsU+L4Yh4=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261217093251eucas1p12691768abb60b30a878ad54bee989cd6~yALNJls2r3191131911eucas1p1b;
 Thu, 17 Dec 2026 09:32:51 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261217093251eusmtip1896128ad548ebe6194065b942a40647c~yALNAtmDA0956909569eusmtip1U;
 Thu, 17 Dec 2026 09:32:51 +0000 (GMT)
Message-ID: <c2fc16fa-b35a-4bd9-8556-d63fe4deec48@samsung.com>
Date: Thu, 17 Dec 2026 10:32:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v2] drm/bridge: Create the private object state before
 calling attach
To: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <sashiko-outbox-274855@kernel.org>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261217093251eucas1p12691768abb60b30a878ad54bee989cd6
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af
X-EPHeader: CA
X-CMS-RootMailID: 20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af
References: <CGME20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af@eucas1p2.samsung.com>
 <20261217085405.1680893-1-m.szyprowski@samsung.com>
 <sashiko-outbox-274855@kernel.org>
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 10:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/bridge: unsynchronized drm_atomic_private_obj_fini() on
>   attach failure

This is a preexisting issue, not a regression from the $subject patch.
privobj_list has no lock, so adding or removing a private object on an
already-registered device races with drm_modeset_lock_all_ctx(). The old
code had the same race in drm_bridge_attach()'s init and in
drm_bridge_detach()'s fini. This needs a separate fix.


> --
>
> commit 459c3c840a443ad0bb91de8af2e7074f4d0bb504
> Author: Marek Szyprowski <m.szyprowski@samsung.com>
>
> drm/bridge: Create the private object state before calling attach
>
> This commit moves drm_atomic_private_obj_init() before linking the bridge
> into the encoder's bridge chain and calling the bridge attach hook, checks
> its return value, and tears the private object down on attach failure.
>
> Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/
>
>> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
>> index b6cdbc172f689..c56b88663248f 100644
>> --- a/drivers/gpu/drm/drm_bridge.c
>> +++ b/drivers/gpu/drm/drm_bridge.c
>> @@ -664,6 +664,16 @@ int drm_bridge_attach(struct drm_encoder *encoder, struct drm_bridge *bridge,
>>  	bridge->dev = encoder->dev;
>>  	bridge->encoder = encoder;
>>  
>> +	/*
>> +	 * The bridge must have a state before it becomes reachable through the
>> +	 * encoder's bridge chain and before its attach hook runs.
>> +	 */
>> +	ret = drm_atomic_private_obj_init(bridge->dev, &bridge->base,
>> +					  bridge->name,
>> +					  &drm_bridge_priv_state_funcs);
>> +	if (ret)
>> +		goto err_reset_bridge;
>> +
>>  	mutex_lock(&encoder->bridge_chain_mutex);
>>  	if (previous)
>>  		list_add(&bridge->chain_node, &previous->chain_node);
>> @@ -674,20 +684,20 @@ int drm_bridge_attach(struct drm_encoder *encoder, struct drm_bridge *bridge,
>>  	if (bridge->funcs->attach) {
>>  		ret = bridge->funcs->attach(bridge, encoder, flags);
>>  		if (ret < 0)
>> -			goto err_reset_bridge;
>> +			goto err_unlink_bridge;
>>  	}
>>  
>> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
>> -				    &drm_bridge_priv_state_funcs);
>> -
>>  	return 0;
>>  
>> -err_reset_bridge:
>> -	bridge->dev = NULL;
>> -	bridge->encoder = NULL;
>> +err_unlink_bridge:
>> +	/* Unlink first so nobody can reach the state we are about to free. */
>>  	mutex_lock(&encoder->bridge_chain_mutex);
>>  	list_del(&bridge->chain_node);
>>  	mutex_unlock(&encoder->bridge_chain_mutex);
>> +	drm_atomic_private_obj_fini(&bridge->base);
> [Severity: Medium]
> Can drm_atomic_private_obj_fini() race with concurrent atomic commits when
> bridge->funcs->attach() fails on an already-registered DRM device?
>
> Callers like exynos_dsi_host_attach() invoke drm_bridge_attach() after
> drm_dev_register() without modeset locks, and an attach hook registering a
> connector can itself trigger an atomic commit while attach() is still
> running.
>
> CPU0                                   CPU1
> drm_bridge_attach()
>   drm_atomic_private_obj_init(...)
>   list_add(&bridge->chain_node, ...)
>   bridge->funcs->attach(...)
>                                        drm_atomic_add_encoder_bridges()
>                                          drm_atomic_get_bridge_state()
>                                            drm_modeset_lock(&obj->lock)
>                                            /* captures &bridge->base
>                                               and obj->state */
>     /* returns error */
>   list_del(&bridge->chain_node)
>   drm_atomic_private_obj_fini(...)
>     atomic_destroy_state(obj->state)
>     drm_modeset_lock_fini(&obj->lock)  <-- WARN_ON while still locked
>                                        drm_atomic_helper_swap_state()
>                                          old_obj_state->state = state
>                                            <-- use-after-free
>
> Unlinking bridge->chain_node does not stop a commit that already captured
> &bridge->base and obj->state.  drm_atomic_private_obj_fini() frees
> obj->state without holding obj->lock and tears down the held lock, causing
> a use-after-free and double free in drm_atomic_commit_default_clear().
>
> Separately, dev->mode_config.privobj_list is lockless and
> drm_atomic_private_obj_fini() is only safe after drm_dev_unregister().
> Its list_del_init(&obj->head) self-links the entry, sending a concurrent
> drm_modeset_lock_all_ctx() or __drm_state_dump() into an infinite loop.
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

