Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE720606A684
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RpVxW8Rd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14E961138C0;
	Fri, 18 Dec 2026 19:15:30 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08A701138BD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:15:22 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-55e6cf94434so23286301cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621321; cv=none;
 d=google.com; s=arc-20260327;
 b=k8oCnoWMnZGnLsSHIdriqAouQCC4eYs4QbnZPzyI9xzoZWzdSs2v1H+Oh0n+7kJE7z
 Whb4agikY4wgzGLyKPG1esCe/NxjuJ9lf5lhdxQ7Bp7yYVAIoenap9kaWxrGYDbWouGH
 7fEvlsmUM64LMa03v0JVHdFcOiXsXr3XbObQ7cLZlkJ1vqDRlE9TwZEZIxfgKTqWxmgV
 r8wdDtZ/DN5pe+w3gc7DtRSQ4lCCugdSY+xvhSq/VevNfWlYtxlEKjL2rP4eSfvSDzq9
 5Me5gjpYOXjpIcV9Z6R5VpfpYe9qX4ljhVn40OJoyEuc/Xpc1/2gi4vSx22yCwheq0la
 d/Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
 fh=ht8I66oRNzpLpBt0mdeaCvlENPvnKRqs/0Aj+KqY0DY=;
 b=DL/zWfbSvWZUC+iD5WWvxBwccByXWqjbxreb1uI4yASL4WIZS31e5wuTu4CwqjTsr8
 9ikRQX7vTR/+4X8jp7kBdUjIlpKJXGardctBVOdwIRkDff3zPGAIp3vnlkB+o4sssUxB
 mtLQnNZ1DJCLLu9cEGaYuP1CA8TvMVTCSzhBBvZQH9IKJ9rMgGFOdI/LJ4G8qtwKehcB
 DPuNXOcmDGsURA2GYJ0UKFC/ld8+WYmdQtTs5AIIobDIOedWGGzfzy5lxiuj1XYcL8JT
 N6OQf1tKTsmAPBamfcxaHQY4j2B/v5jtSRhSQzFSHXeURLGVz5cr8dQ4KSrabeipJTjh
 eP8w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621321; x=1798226121;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
 b=RpVxW8Rdqn91bF2RcaPfZ1ulcyboA/BOGdl7hs2d2Z4qWoocMV9olS/9IX9Pyqc75I
 5ADhGbHMEwOM/xc7Ct0ppQB1jBWuQofJmBJdOAuMU98kFgmGA3enisaGeq3xG1hqlBKk
 QAtrhIf737FQDPyLD5uBPhOog9k2AnhfIVbtlBPfin104CCxQzeTRV57pyKdy/Km9WTE
 reliSqYSytCgdHd2k3bEg7lHQPY7N95uIx2L+kl6IYbHZrVotWF6fgVgGC5/h8SxF5E/
 w8ZoiJu6C40y60UId/DfHupKygBg2AP1dIgjcrmZ3G3NhzwparLrL43ZE6+84nGGbcfU
 H0Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621321; x=1798226121;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
 b=Byx86xTYzhumdH/wu1sluNNmok5Z6KUMimOj8qezL2FRR+6BGtbt7ZjBocFodPkl/S
 MrrGFTr9+wrGgwqSMCozZCAt2VcUZ99D00eoJFx2wwHCACOsSS2WeswDCuHa2iqayoIf
 fygzbNu7gjW5/1m+XNxS0/GMXG49fRqr83LvAQp7X3MzMrB7h+V4Jnd9Bs/aFgvo/U/p
 cnscoJWb348NgAHJdivc7/sMXOjTg50ywsgN0XWbA8cfBaVoV1zSP1nciNTdrMLGzeoT
 TgTB0xPoSasdhen1YFxgIHvHK2wo9wQd+SXydhC6HGmTLXLHjYwGBB8kq9MHVhC+nqkM
 lLTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGdltrxv+G9B+FpUmJpeN1hcG41OMlkESpwPC8ZRKtuZJ5ReEeiEdDKly7FXnlDj8Hx2sBkC2o5syw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFwFRl71A6R0ifLJCe34OLXCae9ULPNS7tMyNwt9LwsQgL9YA7l
 tuIuL74rHPPibx3T/XVPkmXUqdmfgzPbHRgsgEU/8OP+tRP5QmC3m58bj2nyyUs6UnSAEPecoQ0
 yPM9LejCZnFXS3Je9bfN25Tp4pknSKCbDArlj6LP1
X-Gm-Gg: AZFdTZeTL11NZkVT7oTpz47qb+bEe4F/lBa/HUVZ9m+QDPwuuK3T9DHevswF3CSxwe1
 89UneIX4JBTRXRu0qIBcplUAg5qpuKq66LdElHmnsiJCVK+jbKptqvHgdkuwA177uPg8efYwQNd
 7+jW8Au3Cs+ZudtmT+xljgnPOOci/9nnCYxo09ssSEHjKT8YvYwgzA3F5lChDaGPVWvNNlndvjV
 9SrFQflSnQCr38oHNSqWbDifsk92YBEATEtOKQGnmkC2RuVjQ31CeINuBzsgfGPN69Lw+nbxDI9
 FMULlek2G4vkv7Nv90CxQhewzyAUxM8afIWf9nCDVVO6YhII/+dmGfMaymMypAiDVKHDUjTJJgJ
 cd2i4Y0KhAzAYq6HZmE1U+/zsBIQ9EffByv1cAdoIPRppe0F6XJYeblrf9xhAeu2xr/lUAzeZ1p
 ulYoXJctZagd6xsac9tqD2wV8TKAoxfNE=
X-Received: by 2002:ac8:5dd4:0:b0:560:4203:6aba with SMTP id
 d75a77b69052e-56050addb3amr110851271cf.51.1797621318054; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:17 -0800
X-Gm-Features: Aa3M54r0HMyuWZLGf_FHlWyBABgJvpnhEIrQCrvB3rBuLZMNEIwLg_FcBmKYlIg
Message-ID: <CAC0gqY6epT3MCQLB4TupoBJ5biPqbPnxgAmNFTiGQDHQjpJo1w@mail.gmail.com>
Subject: Re: [PATCH v8 02/42] drm/vkms: Add dev_lock to protect
 creation/deletion of vkms devices
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:51 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: edec45ca409ae0ee990ad7e7fa2537597642c6e2 ("drm/vkms: Protect configurations lists under RCU")

This Fixes tag points to patch 03 (a later unmerged commit in this series)
and sits after Signed-off-by. Please drop it or merge any needed fix into
patch 03 directly.

> +			dev->enabled = enabled;
> +		}
> +
> +		if (enabled) {
> +			ret = vkms_create_locked(dev->config);

Because device_enabled_store() sets dev->enabled = true and drops
config->lock before calling vkms_create_locked(), any attribute store that
still only takes config->lock (like connector_status_store() between here
and patch 40) can observe dev->enabled == true while config->dev is still
NULL and pass NULL to vkms_trigger_connector_hotplug().

As noted on the cover letter, moving to a snapshot-at-enable design avoids
needing dev_lock and the early dev->enabled flip altogether.

Thanks,
Mark
