Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D155606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UC3Ta9Yq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEDF210E7A9;
	Fri, 18 Dec 2026 19:17:54 +0000 (UTC)
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com
 [209.85.222.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37EE810E7A9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:34 +0000 (UTC)
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-94d593e82e8so204540685a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621453; cv=none;
 d=google.com; s=arc-20260327;
 b=r8COr1U37Mvf1ba54DuwzCGpZpE3IYq2RsWc5WiYvlitG7N262QQiHYWfBAvyduNbb
 wNms34ichFdIKqD30Vuwz1s4oWaIgR/cXaZvolhO1hghprA4BjvnumukzDFrJMlsSAbL
 7b2gGUetEtTHA+51j64q+GCqETecV/Im4p133DZJL4OHwd3/tow1hfQT8EvRI3W5fri+
 xwifEGLftwoEbxlWquI3HMD4f5Q460ovWa0na7qLD5zMbtj2Eq9QXcPecyQ5ENL2lDjp
 kdnnIzbB/HX0ToRW8+OqiceKfHBjzeICM5jnvDlmgOL9x3U4R6vbkAcCUz5aEVmhkycn
 J61Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
 fh=fbcJ0XLxp/QDyZE0IQhxVsElIxu/n4g1Wjj0++kxIRY=;
 b=J6Z7H1PNfeU8/3Si2kp7Z5fvaxD9AfcyDTxr8RBNAgJtNwdStH+3tDC6MdZNFbmi5W
 WsKmlgdlMtqJ1f0XD2v1sz/0m40YmTWWO8v5ZPRkhK8DjQ/hFdLRYdSZPQwprC/5D+v5
 crTqTibwW43lRgjNif2KZ8LnyXk85VbJWEw3JVRRXQVysQzdjrDINqI86bllP7wbH7AV
 Cl5rAwFlvGysnd/Wlcowa8oGP1AbQesF1MR60Su6Hr87bVRk6v23nEDslCR6HQZGALVC
 7+qFS7uRqFFGxo9Si6+19KOWb+F6MnUBGO4AGq2XoiTVBSghQyFtVIjKAsHn1tlQ3seJ
 WQPg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621453; x=1798226253;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
 b=UC3Ta9YqwF95tx0FrjUqGlQ3W+A5apAOk6kW25Y7a7UDurKw8f4VQHaASlzLNo0GH8
 k8atgnrI+0tjnSfiun9aojCmzs7/ICdX/6JQZPUzBS8teWiY+04rf4LG/GnAAVJH6tG+
 uAddLJQNvpeZe4P/Nv1J6cTxeITVuCHUEvAOsGxhqDy4MiWJCm/2Mq/8XGqNKg70RuZZ
 8aWNInrFQBE0EK58FRYAY6S2HB6VWwWx/90EGdqa86E0VbVMcagepICwgeEtOZzBTaTl
 aNoAakCWPRp/juH37y8MlYQ3gX8l9/dx/yOFCdQZY/9iWnc7DX2qbXAoaxOy8Co3YFVx
 wXtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621453; x=1798226253;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
 b=rWminNieNSu7QSgxNQvDfIJ1ZQJt7YH2B4h9oOZjwk8E2cSfd8q4eIvOGeaQlGMDsB
 sAUS5kQS2lJBfgO6BQtk2azSUlxxp5Ho7VEylcVm0+lwD1o5BUUjqNdCp87vCJyXcpwL
 dMN59bgn2T5uBgeNKgBDP+DZlyMtPTpZ52bp77VTiCtN5fSnnOaGqrxp3kgBorbQPHSq
 JcF7HDmmfgmXrI+y6XEV0TFMUy2ZNFIe4DfaLZ6a1rdrVesyofbWy61A99FJc2uAe9Ue
 52rMC2nfwzP88fhy/fYHNnvNyGLxjvVghbXXE54qFgyAMD2G6tA1s/uo5ZU2XwUQ7oi2
 YuFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGg3KIha18jbtS/BwBl16qd5MCClu/h+t7XR8QkG1vZTmw7LuQmJWW6gRE6O4F52WaIMoUrP57XY+U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH34xQcktfCcPQ7drbo5O/lkt+uQmnJ03KBvNYdiZ7tJgg6GEFA
 BKK1dOsxI1zVdMQwdcoslMhp4ZjJyPufRg6maxzk/bE8h6SMKLWyN0P0/gM0VfkVFv5cpCpSME2
 wIzcju9JgyJxzsnj8+rZtYNRmw91BpYEyioZE83eD
X-Gm-Gg: AZFdTZcvAh8ye3icl9dsswTX43nk5wccTJ2o1oeXLpxjxkbFcQNwBVGBhiODef2188u
 g7/aqpVK6hCYxsO3JHZCKUED/FvGUoOs3hdKORbc6YIb87/jFZb7e1EEASSP5t9trsrmcyyPk1Q
 jhdhX7w3DVPJi3WHnIrfV8cGYU9CuxkibftnKbU5gka3d0hSW9ZbW8M3dpYpCnYguNq7cVPsAND
 Z2GiKzCPGeza6DxP30KnB4eSSNO9/wKti7jWWA8PTaE46aDrhB1RVS1gbrUDQovH7UG7xXkhWeF
 HC+fc+8u5WhoeYbwXG1LFM+B1iN5EkojyD1kxcEyCVG4+hVf5xbs75n+ZS2h0jwOjGe/5MmhBqq
 aMTTBrXEreeCuoMd5gA3SMvy5AJ+s2BAlBL/olgWyETkM0BXZp4c2W33+X0mD/FFh7cwl4+tIsS
 daTqbHwHlk8w==
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id
 af79cd13be357-94f11622913mr1118501585a.19.1797621452210; Fri, 18 Dec 2026
 11:17:32 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:31 -0800
In-Reply-To: <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:30 -0800
X-Gm-Features: Aa3M54qdEVPrxmAU6HZNq5qVR1V0Oi1xTcj1Ut-i_MikcvJnINGySCxXmyC0i7E
Message-ID: <CAC0gqY4P1Khys1ycR_UoG255fz3Y_-W-ksM4wD-u3Rx8r+r6ZQ@mail.gmail.com>
Subject: Re: [PATCH v8 26/42] drm/vkms: Introduce config for plane zpos
 property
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

On Fri, Dec 18, 2026 at 19:28:15 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (vkms_config_plane_get_zpos_enabled(plane_cfg)) {
> +		if (vkms_config_plane_get_zpos_mutable(plane_cfg)) {
> +			drm_plane_create_zpos_property(&plane->base,

Three things on this patch:
1. `zpos_initial`, `zpos_min`, and `zpos_max` accept any unsigned int.
   However, drm_atomic_commit_zpos_cmp() in drivers/gpu/drm/drm_blend.c
   computes `return sa->zpos - sb->zpos;` as a signed int, so values above
   INT_MAX overflow and invert or break sort() order. Could we add a prep
   patch fixing drm_atomic_commit_zpos_cmp() to compare without
   subtraction, or cap zpos values to <= INT_MAX in
   vkms_config_valid_plane_zpos()?
2. vkms_plane_init() ignores the return values of
   drm_plane_create_zpos_property() and
   drm_plane_create_zpos_immutable_property() here (patch 27 adds the
   checks later; folding them into this patch keeps the error handling
   with the code that adds the calls).
3. Could we add KUnit cases to vkms_config_test_valid_plane_zpos() for
   mixed `zpos_enabled` across planes on the same device (must fail
   vkms_config_is_valid()) and `zpos_enabled=true, zpos_mutable=false,
   min > max` (must pass)?

Thanks,
Mark
