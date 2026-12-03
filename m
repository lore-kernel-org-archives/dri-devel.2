Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED48606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UlyU+NnT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EA7010E60D;
	Thu,  3 Dec 2026 10:30:54 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46D60112697
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796293846;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IbnuKEZAIsHMKGwTkQKteuU2qQNzULGvD2bGfvrxGNU=;
 b=UlyU+NnTHPTLpWutbaceovnQ1AWyzQc/2FlDOQipoZpu08kq54OsC2n4JsKD4bepRmPBS+
 cC3FWjtCY199V/N2iX7yK7lnDP7sIVR669YWrx6GUKvvxLbdZa8r+8by9fR1e0KAcaXqYr
 FuxY9ozd7edYURjsIYajmrV7jof+XNI=
X-MC-Rep: binary re single
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-64-g_XAUZmiPHSMmN1TRyF20w-1; Thu, 3 Dec 2026 10:30:44 +0000
X-MC-Unique: g_XAUZmiPHSMmN1TRyF20w-1
X-Mimecast-MFC-AGG-ID: g_XAUZmiPHSMmN1TRyF20w_1796293843
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so975242eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:30:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293843; x=1796898643;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IbnuKEZAIsHMKGwTkQKteuU2qQNzULGvD2bGfvrxGNU=;
 b=1ph3ZJtPXcdahHa7s0h+Tz2CEid43C444CCCVllzWaYQGv7lVSLhmwBqo5HkXXA8h0
 Pwrbmq8dk4cHHWgRd6zpk+jASx40rP23nfozs+77fQWLOQ5GAYxtI78B0IHr7UYdER3A
 Thl7ytXu0vnvSIs8nI68dwFGET0bUID8/0rXQGQHSfsKELtfJDZ9mgwj2YXDjIijXxNl
 iVMbTaHL43haXyTR/p6U+KdM2JQCvDc/UOrbItcip2Nj4HRTRmv91KT69zTbFNQVyZrO
 KMl3OICxZBdIBiykvWSRge2kmONPoSCK9r/u0NorsFWps/HDdwvyLzcBedxvIoZ70WvC
 7YGg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+D9PP56iX07RNcStvF/AshO7wog2BX8oUsL66R00iVIs0vrl16OStFP1/L6BCwTgD2A9YOxk+54A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9oyof9rtb3SOoMX/wcmid1YTZ8SU3hHUPo/xv2JA/BPQqpp06B
 I3cq+ikpN9EV6OrMQaxtZNbECcvry/m6sSkZIxjnVS373vS6wD4zb87xuRsN5shKqVcX86LQ6gJ
 D5XQVIM7sNE1Pury76qo0sYgElz5oSKONPmT5btDfXzO82oV1Qvk2Id4liWTgA65zN2WRVw==
X-Gm-Gg: AZFdTZetFQoRNFUzkUiu6aMSq/So5S+rFgTfTdovtjEFXN2DomoSeGVKdrJaDTg8yo3
 ekPnQfZkKBkJtEt+Bra5IPsV9G2746b1n6+PTDCiAK9I4YPj5enl7reqdISBTxMQz7hci9JeN7f
 7hAC78Nj5T2nAwluwgrCftzEVOueAUQZM0qp6eOx51Epv9mYXFvFINOKcRz5vND+m7/Le3D5v+4
 uMJmDRepXiLvYjDQDI90lI/2hyKRNw6gmS1Bnx6UHRSCUB799lkqyHclrhlaQvc1kr29pPOTbtK
 YHhRtguQTpNuj8Q4FRA04HyPb/O2ntEcBHvxKSGXpsBwI943TBSJr8CGWXuH1jHzL94j2aLMuE2
 pOpZ+RP9zynBYgv+HF5m7eYATP+WwvC4NmKZZ5XzeO+mPsOxwceldR5IuPJPfa/7toLn9lqZ/O+
 RfGuwwUUE=
X-Received: by 2002:a05:7301:6786:b0:386:c453:dfd8 with SMTP id
 5a478bee46e88-38742d5d9dfmr2275224eec.14.1796293842682; 
 Thu, 03 Dec 2026 02:30:42 -0800 (PST)
X-Received: by 2002:a05:7301:6786:b0:386:c453:dfd8 with SMTP id
 5a478bee46e88-38742d5d9dfmr2275187eec.14.1796293842003; 
 Thu, 03 Dec 2026 02:30:42 -0800 (PST)
Received: from localhost ([77.67.24.218]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672c6f31sm125419992eec.15.2026.12.03.02.30.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:30:41 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Jyri Sarha
 <jyri.sarha@iki.fi>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Devarsh Thakkar <devarsht@ti.com>, dri-devel@lists.freedesktop.org,
 Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v10 01/36] drm/bridge-helper: Don't unlock the
 connection mutex after a backoff
In-Reply-To: <20261127-drm-state-readout-v10-1-0259582d45a8@kernel.org>
References: <20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org>
 <20261127-drm-state-readout-v10-1-0259582d45a8@kernel.org>
Date: Thu, 03 Dec 2026 11:30:36 +0100
Message-ID: <xlv1ld66psfn.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gqBwVxevuiZbI1FRrtuVYPa5GkArb7tKK9YslUL4S0E_1796293843
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Maxime Ripard <mripard@kernel.org> writes:

> drm_bridge_helper_reset_crtc() takes the connection mutex using the
> acquire context provided by the caller, and then relies on
> drm_atomic_get_connector_for_encoder() and
> drm_atomic_helper_reset_crtc() that both use the same context.
>
> However, drm_atomic_get_connector_for_encoder() takes the connection
> mutex itself and unlocks it on its way out. The connection mutex taken
> by drm_bridge_helper_reset_crtc() was thus already released when the
> function unlocked it again on its exit path, and the connector state
> was looked at without holding it.
>
> The callers already have to release the context locks through
> drm_modeset_drop_locks() and to handle the -EDEADLK error, so we can
> leave the connection mutex release to them. Look the connector up with
> drm_atomic_get_connector_for_encoder_locked() instead, so that the
> connection mutex stays held from the lookup until the CRTC reset, and
> make sure the connector is bound to a CRTC before resetting it.
>
> Fixes: 56ae62124177 ("drm/bridge: Add helper to reset bridge pipeline")
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
