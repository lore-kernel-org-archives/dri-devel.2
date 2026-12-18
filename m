Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD31A606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ny91tOLi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31DA0113A00;
	Fri, 18 Dec 2026 19:16:20 +0000 (UTC)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com
 [209.85.222.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07E7E1139FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:13 +0000 (UTC)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-9497a167a6aso113801185a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621373; cv=none;
 d=google.com; s=arc-20260327;
 b=FvhdJ+RfD4SDcWnKc+U1Olz1NdYmF2D+tUmf7VR1pOvorV8e3HtTyz1X1kBtrf5hSZ
 kWqqQdtAz2FwVrCusMGLbTeZgFvSmnQJgJ4ED3WkxP4niauKC4Nh6KxvKcDSmWgqmaM7
 jmcUdcFZpWa1nTR5elrW5mJfvZ4d3mkOGr6PYNuDFnzK7I1Q4jnW7fdltlVyCAyFpIsM
 jA8n12s7AHfBg4sVgtzHhWqOkptwgdq13/YFvNaZZS/vtrG9dOS/wY8bHEgQ+T/CWsfC
 8OXZ4naiUbx5XZr4d8V9nNx1oNVpU7GlgZcPNMvk9iXB/9RmDADwrvCKCNJW4aapirvp
 8/kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
 fh=1dtU1C/9qmsbH4tZFXhiH7AqNSTKmqqHDxVsUI6DG8E=;
 b=VI3ZIIOUQkUF2SdjFNDALmuXEHo6CT78yWH/EGRsCCqs+ZTRyWcvlJ+xKl3+SjNVvO
 npSYygZJ74HeLrW7H+IFGB+QCmsfjNrkeXqoZ3e1tgkt0os4iBmn7lnXpf4as/VqBbKi
 y4yuoGz63C12y9vbZOU9SEPI4IWi5Thv6TYxIJ08eWmx0XkXwCqY9fMuTnAygrcM9gHh
 dB3MI7gYcjVH+cwTGvsiqdu6V2BR9rIZuwze3BS0rnKmJvv3SNVHXW3Zbm8ot5f0EcQZ
 khC2QxZaG2YaRb/ffMeC//Tb1RXPew7dKZnPPXeG4MijIEy1yjni4w0Vn8SjioF5HzKu
 QuLw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621373; x=1798226173;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
 b=Ny91tOLiWCgBOau27U6FA1l+LAheT0E++akNi9xOBjCc7ZIsvQI560xekYLDkRZ6Pk
 qP/MmPT/9xmQGBBTi3ua4/U0ufK9rlXWDQBY6dMKFiAqlfhxibIsQrTou45PT5HWxOh/
 c4ND4sfChO4X4hzv4mtv+O6sA0ipcAy2I7pxZyO5ExT0c1I36pVTw7iEoZFcaOvCYGZv
 I3zDZpa+FCLmrSH5WHWUBCdO2tplUDic9dxhetHNjyfTShtMunywBD2YD3BWCUQjGFzZ
 xZfNAoeaAqpxduD4TXGXbA+LWzWnD72wwqUzhoIB4omgTyPCJzrek9LP8YOEzO/dO+Aj
 YbYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621373; x=1798226173;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
 b=F+ut/1X3ekX9IIkEb/Iv1jfbk6R5f8hpr5hxvgEKpiFnC9lXJP05LGPgewdfzBdrlc
 dw3NnPdciGb2y2pZ5aXSKxUfqVr5QoOI0BMc4nF9irr/OTYxrO6SrD2dm2uTJ4HrOcYH
 Nh8le4AdCeoEVk5EBt5uR/9JdUBuDpytiR8F5wctLo9dQoBjQxo0TCp0Pe4dO4OamYXE
 NR87fH+l3bpBAlCOBWupe8adLS8te8x54+RyNhmM6Vx+2Bs+/MTzh2HUpyn8QvejETva
 dTdCg9sA85Fg05j+PPXYNrbrFJehj9p8zoAqEZYmgdgcXM+vDLjYji3LKHlxxVG97LFh
 V3+A==
X-Forwarded-Encrypted: i=1;
 AL+hErFFGBnX0vkFFhH8EPKkrLbNv3W7sV7NEFHx35wXyWhI7sevl1WimyMis+6WAtQOlNW8J3eHbdwBJY8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0lkhBRAZ2xSBRBSGCahxEawvz/yqDaiHUtW0Xzkbennb0/XGK
 a0+7S8sqxjPtt5QDasR3EZkttAoGYm7auy1N3ulLyHi3rhu3Pkm60v9sCfY8/c/yw+Uj2OxyUGu
 n0IQ820famiyhir/cbrosYWfpUDH7QW3J+N7ev00e
X-Gm-Gg: AZFdTZfOtM10BZZve2Ia23uupwUIrmM7Ys3X4aheFvCNB0DljWDQhEPKNkIAGRE+Ocx
 XZCNIxTimua/guyGSsst1bfl6FBVCOqy76t7XPBtjZOtQGa5IHZ0wea1D25H+WBrkIW34KnzAx0
 jnyRZtorjfTTy8xV7GQu2PXHRTMxnabe7ZECWaEnWn7NCR/70hu70fkPk6M5q1AD1EjGyr3Z7zN
 Vd4nTwoa3ELQsvjxpa+7BNsMlZoBx/xnKwH60tWxzAZ103SIdolotn8Vj/j5w0y8Z5EWas6v+HJ
 WFoD3NCydYLMAL0HFEtyHGY/KiUhCFGUwNea4x0bhwBJEDcwdDsaW3XdprVD43CCxeqdZOB+tac
 xHwacZt24H6fRebcEOt0RNHu8FtRRu9kOy/PbZ2ZNT7PXRikoc3kUyPSnA5FLqQPj0ABY5enN7z
 /hLtGJl6eRsQ==
X-Received: by 2002:a05:620a:280d:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-95159ba930emr191487185a.1.1797621372210; Fri, 18 Dec 2026
 11:16:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:11 -0800
X-Gm-Features: Aa3M54qtD-WBMmznXob5VvoJY7eXu0hsvxLr9Oi9fsceVqf6Cm4oT1H09TdFs0Q
Message-ID: <CAC0gqY7NbFqZG7UOCHagFASDE9uFafdGUay8h4D2sYTNK30XLQ@mail.gmail.com>
Subject: Re: [PATCH v8 09/42] drm/atomic-state-helper: Properly load default
 value for rotation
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

On Fri, Dec 18, 2026 at 19:27:58 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	plane_state->plane = plane;
>  	plane_state->rotation = DRM_MODE_ROTATE_0;
> +	if (plane->rotation_property &&
> +	    !drm_object_property_get_default_value(&plane->base,
> +						   plane->rotation_property,
> +						   &val))
> +		plane_state->rotation = val;

This matches how the other properties in
__drm_atomic_helper_plane_state_init() load their defaults.

However, drm_client_modeset_commit_atomic() in
drivers/gpu/drm/drm_client_modeset.c still sets
`plane_state->rotation = DRM_MODE_ROTATE_0;` unconditionally. Because
vkms_drv.c calls drm_client_setup(), a primary plane configured to only
support 90 and 180 degrees will still get forced back to ROTATE_0 during
fbdev/client modeset.

Could we update drm_client_modeset_commit_atomic() to fall back to the
property's default value as well?

Thanks,
Mark
