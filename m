Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C08C606A686
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dFMpH1KE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEB1D113881;
	Fri, 18 Dec 2026 19:15:24 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1E88113881
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:15:18 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-5569551d19dso9282331cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:15:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621317; cv=none;
 d=google.com; s=arc-20260327;
 b=ceMTfgxW3OY870rnICQLxBAP9kIgqhaVInxsRzyIg9mJN5e1+rYrCG60mppvFpeE/I
 vPr8i8+qbE4oMrMXqr41nwpKFssN+4r/v7GWtwe1lgWPHcGOkyPoHRqYotN/6S6zE5Az
 xdRnv38MO0/em4KhZhnY0AEkyTt7jIeklERYgfXDZqbPVJTGFUhWWTbwwf0Nm43yqQxU
 mpdSh4zkIX26fAmuq0AM04Hsrlw3M1q5wl/l5j7eZZi9E9qf7xEjDINe7MdGqzpUlcBp
 2fIGntTqjM6is2J0uqogNLWxYYW+6zlzCAowTQcoXcJS3N4EN8KTWwV5ndWr2Cxfj318
 xA3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
 fh=ONseH6trMBhtmOhkKe9lgb8EiVxnZsNw/bMitHqhCiE=;
 b=IyOE3lp7buTUK0ForqPczhviGiXNXnvrGTmPBm1bqOxvn3wDtbTc3MP3dSQ+LNMqvt
 CAyDQH4DTJhnKPE1xGlV/YkolnaEXrizxBvbvy4LglXbrat2e+UoowkqFEQuMN/n6Cc/
 bnMC9gADk7JjLl4PNHLiTaoySEI+5fzAnVV0PjubI7fk5O/wN7ap4jZwVjCye+c6VkO6
 WcB2ef0aoQFBvzsK/ZEUvUPZrqg6+lUW2kq2t15i6wxH8OVtQomdjIwLlpvX4xyD5z1a
 YTFbu2lyUj02y5stiPNvv/eG8M1s8xSl4gTzoBOKtvSwyJ4nF31JElCZZKiy9DwqEZuJ
 IlLw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621317; x=1798226117;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
 b=dFMpH1KEfLOjwc1wdfPHdukzAmmwSsCGw92T0uDPcm2oLgNBtUthcwZf7keyoid5wE
 nIZQfvcJS+pqUv6l8o6MyXFDss82uhVEfT0174S4P/AAYxjY2zWcxOJ784wQKTNJ7Mg5
 Olp9IS137BvF1Vc4b/iEOmh9MEhijXGi8kg2Tq36uA8fYQbsLqEgPGTA9TfPmYqhJO0x
 GC1eaEX+semGSB6CugR7ZnTjnjMD4juo3UQdxdd3py6woGfj1yq35eh2nfR/Eee2FvEm
 sSn+SWXblH5yoVZj5rdxVF9xZExTLymIxvCwVB2Sshn/6qWCf/+qNcrHuWrgrt17DrNv
 j2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621317; x=1798226117;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
 b=OYboMGgvs2uJa4f7gEGeyWr+tDjale0QgVTjhcsswg0F96Oq0jl2KzjEXgDH9JE6y1
 ig5+rx7fMvcGXY0xZWlzCGGL9M6jb5N16dGz6Rw7YS8V6wFAq5DhNm0X8lL2bKDmaH1F
 XV9hVDQ/UQJjgL2cYTWdXxKBnQK4Vm3oe1B8cKxPw93W/rPxjSJqMRLqMoCfQzwsDYu6
 eFwW3RpsuNEIjeZjk6Au2KXQEn7+ScKJYCAJISz7sM7mL1+djveq1YtqVtcvvib4DyHY
 EOdvmQYdwRyStgNtULqw5u5Q+gpGOZIQ+33SuUkyLfa6q4opLxWt7f3AdCV0crnS0TXr
 Dl2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHbKhP9mvWUVXYzbTtzIvSTI/Wa089Z7heA3XIb4kAXK93FGontkzaDoSpx+eutijQ7/n2fsCone7I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCLdIj9wP+JeeuFdYkVyUrB5i9yIpke28lsSA4tnuQoW+0SR/o
 KUlO8r6Jefe7Cig062L9k3yoypu2NsFRCR2zdLfFplTnv+MNb0jV2zNSTgIdYekp1qh+cfnnqkJ
 sdKSb/fqMvuLx3dK9ah8Py3S0t3C7r6Leqi13fuqS
X-Gm-Gg: AZFdTZfO78takZE9nM8HpJJUAL3SmROLODNEoW+8QwYTY1d8MFkh6kQoU3wCDtcfqH8
 PhzRp/8cnj6HM+MuaZPIU+zFCJIOMhU4OQ2AkSqoA+d/CSyuzxDzwwgAEy8Fz3Qj4HKyoiHhf9x
 yu8/zvtGR/qIEwKtUbbZORebPhgts/ZR0DPJJOu2YN9ATr+iT41YKcXi8SRuJjZ2lFsapfQ7Lh2
 Nw5lg2bCMBl07Xp1BMmBWIeGyL/ukItB3N7bTw+c3VHsHlq0rNy6+psBgDlTNaUwmxYwIdZuPa3
 j+Q9R2Kdk5I3THZOSJewEyK9DvNAvqhDd1xHFDwhfG889pDf6LCBqWW7WvuYYsxlzG4qERP7RwY
 8Q/Wy/Bp6KsrKlU56O8gyltheNXlelT/2jFu7dAU0e8d+50SFmh1t6gDRH8XK4NnuykPKBnXbrr
 ziPnSNqlidMYU255AchHFL/4E0iOZNC2o=
X-Received: by 2002:a05:622a:451:b0:560:247e:af5e with SMTP id
 d75a77b69052e-560669312f1mr17773781cf.24.1797621314595; Fri, 18 Dec 2026
 11:15:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:13 -0800
In-Reply-To: <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:13 -0800
X-Gm-Features: Aa3M54p8TVhNk4OPaOPOtqrShiLYsCZ4eNuhYlVq1Oq8Rl0mI1frc5Ytc1VEOmM
Message-ID: <CAC0gqY48oBk0mMCA0wqaROZQUztPTAD7q4Vo4xKo4DpH0AWVLg@mail.gmail.com>
Subject: Re: [PATCH v8 01/42] drm/vkms: Move lock to vkms_config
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

On Fri, Dec 18, 2026 at 19:27:50 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  * @crtcs: List of CRTCs configured for the device
>  * @encoders: List of encoders configured for the device
>  * @connectors: List of connectors configured for the device
> + * @lock: Protects the whole configuration (lists and item fields) against
> + *        concurrent access from the configfs, debugfs and DRM paths

The mechanical move of the mutex looks right on its own, though if we
switch to the snapshot-at-enable model discussed on the cover letter, this
patch can be dropped and the lock can stay in vkms_configfs_device.

Nit: the kerneldoc here says @lock protects debugfs paths too, whereas
patch 03 switches debugfs to RCU without taking @lock.

Thanks,
Mark
