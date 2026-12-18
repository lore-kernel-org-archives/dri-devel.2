Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A52B606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F4tqVv+o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F995113A27;
	Fri, 18 Dec 2026 19:19:13 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 089EC113A1B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:46 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-537548b811aso15648751cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621525; cv=none;
 d=google.com; s=arc-20260327;
 b=S5bQ7tLFBvnzekBnuI80O7CnkGeOoc0nFY5ImI707ahIsxaCdIUc0mlYRRvYIJhbad
 d47JRrt/3f6tURubqVgMsAJl3Giwh6/iAC7fCiSgHlntM3pdyzEs14jz+Cs73tD6S+uE
 cUcTTH8Gd/TviIOj/SKT7aOqxH9+leW380O1ZufaYlCl8QR3xPw4+YyaPZnWvwu7ptsS
 MIxf4MQwu20TkL8cfHcwaLWn9hAs8cBWv9pmS506XSVKG+YE1R8Yd5qqw9dG8KEmHEd+
 WwYEMuZ5VowoiW+3rKO9IdvYMF1OhBesIUIjdna8HChntpLjVs7M7sPuT+uFHtpNzGvY
 HstA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
 fh=TLAJJ8eqLQHXg1uuWuY5WKHNWgnVc954aIl2GhjImSI=;
 b=ZYx3argJ1fPTpNcWhoJNbrfinO2ZKhdTOBvly2eLPC36yevtxuzXPujNxWliPjGXyZ
 6yxoB6nVVabsD09r4vP9T5NLM0PRPvXLzw5/+B5DWTMOhLOgKXMyySqeam378r4tJuFn
 C3a0rFRF8EsGYoGo8cllKL7QNcIAtMRNdhl0GjxlTWURFHUVzhP4MTmVEb2D3gfJChlO
 6gLTrRjXgxnDanHRXi9S73t8RoV4XPKwM/atthvMYh8Cr9HvcPTM92682+dS6gxI4jO6
 UYNBvAcex881dsPMK/V2Y01D5w6ewB2R2c7np4EfBQBxZ6Kxr4jmXlyNZUxiSbD7iYd1
 JaCA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621525; x=1798226325;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
 b=F4tqVv+o2RvqURO998Iwu5guNoJFtAVkhBZt/VI4baGIJA7/2qLB9BDqmkHc1pCYEr
 2o8MlPpGQbccqbSVyVzC3BSVX7hqMf8I4GbLZMnqZKrLHlKAS4R7GL/YY9lZItK9PwSp
 VwqutNneVRJ2fm3WUSEZCf5a3QVT2SLsFweSMItMeHyvuOQaLsxxTq+FHBjpGDsa7i6h
 MuLpCDovU4yj/TUduCLaONRmJIjCFjGUGi0vbKQUm8m1GLobUKnOjTBdrozukGnfow9+
 apO6SBHm60nfH2Xnk/s/4P5be1xAVFCpMKWVa6MhlmYsWRh4IwQVMHh2NvJmEsXyeh9q
 OWHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621525; x=1798226325;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
 b=N+IN/0iJ94FI6xjtIFWY3uwKFEvFyvl/raU5RO/63x1tv8MwKh0WfR1rb4eETG2KYm
 hoNCaaw0DcXNqkYO8z4Gq+DNLcrvzeUL+Q7FqR6F0HR8BmPpGyrQAvfJmQleWlIpHs3f
 tqW7HlaFBHbathzTW2u4EVrx5FOkpqUO7Y3YiyoD4e8De9fYKLel5KnxiCe5HYEsFqHN
 PCmImw4+7Qkhb5ndu3zU5LrBoheP2Vhi1RFwbVTF839NC0WCK+E6mstPEY4mRd389oPu
 1DDRJwaSaqZhYHMyYo/Gp8PzlMsA/WNmRqVuPWxsr89acMXb6b1qLpSqX3JaoXWeorvQ
 06dQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF4NuCi44tZZBllRFALJs73jTzzp0KikngC+uy66+qydEOhEd+1lk5g5MFg5dBOIngadP8QmTmPbfo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHy76VpGf6SlWKkOnJ/EhT7azytVVnyfqWh6KErne1xnDYOKCZA
 +SUFoKpMuTQzkw70zaZ/17bVaUQjQn2VaWVd9+WhHfl6COssRkmc9VALONcN1TFFLshBeBMNzUE
 3dxKdoAl9NBGbGBTDrgnr1r9ItKa/KxlqgDaAMbBE
X-Gm-Gg: AZFdTZeOa2rdFJe2Yw86Xs63EQ8uGkIwCvyo/uuW/dtYCLnFafm1WbGWvHl9MrLBiOF
 zCXs9KtAOwUo88QF+ZE6qjKMR180GSKSZTDRLY4OAyMz2jtBBuRCv4aEUaTpNB2fE87WU1Eh1qo
 yTWNxwMv/6ieKfMpXY0TP7K2BZHao/n34lZIAbZNPic67OsV97dcPKb9nj9f86uktTvLVeIpr2D
 vVAVSDJxgzpegeUQcVVc8u7UxCReuWP7Q745CdH0pCgmiBmX2PETPs2hhCoPU5MyBCfhRd3wuru
 Ur7u5BX+GrWfOlSx5R+N1p+6Nf7jckEIcmegy1vOMRfatMwWQz3u0pxydKdMxUY2h3wFJSOuOP3
 OquCNcHS2Vk8HXNKVEs0Lt3cN1JWYFoey5znrpPFQaIT+h9E+sjIRsFDoL2Lx04ezZ4WSELf2Qa
 20RI0IzyKD6A==
X-Received: by 2002:a05:622a:a946:10b0:560:3d60:c7e3 with SMTP id
 d75a77b69052e-56050af2d2dmr96884821cf.57.1797621524316; Fri, 18 Dec 2026
 11:18:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:43 -0800
In-Reply-To: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:43 -0800
X-Gm-Features: Aa3M54rYTPEIy-myGSCU3gWD7pIfo8QG0ZIPvvsaLFpoS0cWFbhgD4nIy1XDPHI
Message-ID: <CAC0gqY6_HAMvT+ezcb+WdibqZXwBi9o5UVD6uOD8AJftL3gDTA@mail.gmail.com>
Subject: Re: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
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

On Fri, Dec 18, 2026 at 19:28:27 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	/*
> +	 * The caller must hold dev->mode_config.mutex (or run before the
> +	 * device is registered, when no modeset can be in flight):
> +	 * connector->encoder is written by the atomic path under the same
> +	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
> +	 * plain accesses are serialized against it.
> +	 */
> +	if (connector->encoder == encoder)
> +		connector->encoder = NULL;

I think we should drop this patch and keep `possible_encoders` immutable
while a connector is enabled (returning -EBUSY in ConfigFS instead).

The locking assumption here does not hold in atomic drivers: per its own
kerneldoc (`drivers/gpu/drm/drm_atomic_helper.c`),
`drm_atomic_helper_update_legacy_modeset_state()` is not serialized by
`dev->mode_config.mutex` (nonblocking commits run `commit_work` without
modeset locks). Clearing `connector->encoder = NULL` can race
`connector->encoder->crtc = NULL` and leave `encoder->crtc` and
`connector->state->best_encoder` stale.

More importantly, `drm_mode_getconnector()` (`drm_connector.c`) reads
`connector->possible_encoders` twice outside `mode_config.mutex`: first
`hweight32()` to check `out_resp->count_encoders >= encoders_count`, and
then looping `drm_connector_for_each_possible_encoder()` to `put_user()`
into userspace. Mutating `possible_encoders` at runtime lets a concurrent
attach overflow the userspace `encoders_ptr` buffer.

Requiring userspace to disable a dynamic connector, update
`possible_encoders`, and re-enable it avoids both races cleanly and lets
us drop this helper.

Thanks,
Mark
