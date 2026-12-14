Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30286606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cET3JNnL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8543010F989;
	Mon, 14 Dec 2026 18:51:24 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0DBE10F98A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:51:18 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b4d543b6b6so24451647b3.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797274277; x=1797879077;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3Ka3L5+BmhTlRIo+0TauuK2E1O7zhJCluHeOPXhNNM4=;
 b=cET3JNnLbYWV6h1FyRyiBZaMfAjkow94UNFCRd8McuF53si55AdRN3YyxBpvbnIH6I
 34d4Tpl3HPIPqh+zxUQz19XHux0lfB5phw5+8CIWtH5E2glyRPiaBp8LFPymoty6FYuz
 M56I0nL/VTfI9GGuUONL4jgQQLjdt9eaV/rqPJQ1XHc8DI45/6GNcS7Z76qeIY2Glj0P
 d/YRqM+ZM/SR7kRIDrBU1CcSgIDr/0Wofq7TGVxVwnPN+OwaPSs4bj9AuCxw1U6wT/eF
 URwX2sYEM8nSmdoDHxq7bBJDREr+ADfexmLvhzNdRREI1vnaqakmNDdekrDjZO5Szqgk
 NKUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797274277; x=1797879077;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Ka3L5+BmhTlRIo+0TauuK2E1O7zhJCluHeOPXhNNM4=;
 b=MlJ02UjhretjQ73fUhmTgBgi+KfWsvaowltDXB60j0cEvVdFMrbkrTGp8aE6wLF8CD
 GSU6W3CVm9q7KprCc8d0NWbgevh5ylY9OwDeOcYrgl9ck3Xj2knJfV5ukvLC9oNxZZdu
 6t1ulkkYalymnZ1eITcYixmr6Gze7muz3bmq8csMAJ5LiGcU3ApsFfwkFpM2t85XkW6j
 cCuLTQiY985goMbrD7fK9eLoin54ErxadxV01HNwblvHdG+BTIHhulzseZUChZ+HW8+d
 XjqGzLo4GuxgN2P52SoYrzHTQaaT7V8VwFZRWVJPCDsSZOHz7D78ekOr5jdsfS3DRd6e
 z4yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHOQtwrSMBTwd8BOBIOg3T/eGUmV2U3hMDNeZfjnA8cSRL78OhVjJ224qYFshLYblS2rOMkVmZapqw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH697z5LPtdsh5tG9ULt7cATCSmj9XeVp6UXXbZitIdxPNZukH2
 j1Uy2hrSyWPwKFG8fVl/hASlmq2kUXC+Oe0yp4uskvof3rFAGNoj4fSti2MOqVLirfs=
X-Gm-Gg: AZFdTZcegAC0reTHiT2Po4rApeODiAOW8Q0/BvHc1Ts4SshDXYwEH0hrv2HFq3oGJjF
 JbRF+SBgQq5fs4qvSPQoE4ntgwhzndOnoWCfCNKGn2yYg96vcJeyOUtwKvO2s50Uo19fUaywhYJ
 9q0KNZ1jB45ClsXIXeNmhrFZukoHRFWcI4XhsBKhFQZc5KtnPgca/TkpVDcxU4wa6qyrF2yEBJl
 n5bOL3LV4JLM3e2SAA0DlW9U9MCQRZ0wGlsoV0g1ZdGOBuzwHHlzpM4sY6U6gZHPEIx/Ha83cp6
 MexAPkwyWMV7bFg35FBdBTTrYxXWpwmgt2Qi/9FNulEL8hHU4xZrtW/kfP3B8NVxgj1H0UAn7Ma
 XP0Y97ROmndjzSLRLjJn6zH+qV4V3aDLXlF/3rkJjctY72RVu40Mn2DFfeBlISRigbMrdDHip3h
 fJg+FQMfXp4KvNJxQnr28MmrtRYP1pUZmvIrdBEfSZFC+2VaNauK1SnQpBr6aNgyK1M7cV/YYh1
 EVzu6+HO3o5bQti7i38ECEC/5gSE/VFglHU0WQJGclW28J3yRwPWYBfWNyg1RfnlBXFQARqTcHy
 B3HxZFKaXSInye3Tk97GAJECILmJKOhB3l8f/5c5hV/Ah+6UkOGpqbHH6tnzT5cJ4aBEhTbR2QJ
 ISQ==
X-Received: by 2002:a05:690c:c50d:b0:8b0:acc6:8e81 with SMTP id
 00721157ae682-8b77732e85fmr35072787b3.1.1797274277598; 
 Mon, 14 Dec 2026 10:51:17 -0800 (PST)
Received: from ?IPV6:2001:1308:2636:dc00:b270:c094:9396:69b2?
 ([2001:1308:2636:dc00:b270:c094:9396:69b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b84899asm29086577b3.34.2026.12.14.10.51.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 10:51:17 -0800 (PST)
Message-ID: <d89121f4-b9cf-486c-bdf8-10d64ef5f03b@baylibre.com>
Date: Mon, 14 Dec 2026 14:51:16 -0400
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Daniel Drake <ddrake@baylibre.com>
Subject: Re: [PATCH] drm/etnaviv: Run the PPU flop reset on the i.MX 8M Plus
 NPU
To: Mika Tammi <mikatammi@gmail.com>, Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Gert Wollny <gert.wollny@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, etnaviv@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
References: <20261206004740.25246-1-mikatammi@gmail.com>
Content-Language: en-US
In-Reply-To: <20261206004740.25246-1-mikatammi@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 20:47, Mika Tammi wrote:
> The vendor driver runs its flop reset every time it initialises a VIP
> core that lacks one of three hardware fixes (EVIS2_FLOP_RESET_FIX,
> USC_EVICT_CTRL_FIFO_FLOP_RESET_FIX, USC_ASYNC_CP_RTN_FLOP_RESET_FIX in
> its feature database). The NPU of the i.MX 8M Plus (model 0x8000,
> revision 0x8002) lacks the two USC ones, and is not in etnaviv's
> table.
> 
> Without the reset, the first job after the NPU has powered up can hang
> it, with its memory controller left busy. With the reset, no hang was
> seen anymore in extensive testing.
> 
> Add the NPU to the table.
> 
> Signed-off-by: Mika Tammi <mikatammi@gmail.com>

Reviewed-by: Daniel Drake <ddrake@baylibre.com

> Tested on an i.MX 8M Plus with v7.4-rc5: jobs that hung the NPU as its
> first job after a power-up, about once in a hundred power-ups, did not
> in several thousand power-ups with the patch, and Mesa's Teflon tests
> run through. Reproducers are available on request.

I found this issue to be more severe. My understanding is that the NPU
always comes up in some kind of random state, even on cold boot, and
this procedure is used to hopefully bring it into some kind of
consistent state. On my i.MX 8M Plus I found the best reproducer to be
test_teflon's deeplabv3/0013.tflite test.

Running this test on cold boot 90% of the time causes a NPU hang. And,
critically, this gets the NPU into such a confused state that the next
job run will actually corrupt random memory.

With this patch applied, the deeplabv3/0013 NPU hang is eliminated, the
job runs fine, and even when I caused NPU hangs in other contexts by
sending random field values to the NPU, no memory corruption was seen on
subsequent jobs.

Daniel

