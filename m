Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD264606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gqtK98cl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F38C510E80B;
	Fri, 18 Dec 2026 19:17:09 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACEBA10E7A7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:59 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-55f19d45cf4so25715581cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621419; cv=none;
 d=google.com; s=arc-20260327;
 b=qHNEN7/mYYwABIgZG04u2y7RoTX/ogT7G7dOBdW8N1nE7/LBTDI16m5Qy9Se73ox5r
 wGVkSYZ+ZaQj44fN+4pvyTCiLmuMuDITb9gQGnam9mivU4wmv/vazgJQ9bwuGWXzyzF0
 wzs2D9ZDerMobp7tJP3N9nJz4vXu+En3Du5PHmO0FEGmuGmY5WO/YAYh5PalmzWe8q3e
 YBPNDJFruNQCsApnhqgiuUq17Ad2B+8hl/4osl/PerxIKZpk0agn2galwQwV7JTW98yE
 t/XPIszfxKPzCOshA+yKDzvOpPsfQj/1Q6K6feamRE4/xtmHnQW26UHO10SAseU8L7h6
 QQ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
 fh=Mi4nRlt78tM/eR0DYHOqse3+YXt/tmC0pJNIPvL9Z0M=;
 b=kbeV14TL/vSfS/Lp1nyDyNSu2xQg2UhgMGJ0B1FXYYJGr9OVRIQAUNfh5a6hQ52MqI
 lW1BDycRNL23cQXbR00T40CxtNQ5o6hw3BI3ZQjqitJrUkgvQt6lVFmwAMvB+TmqnfNb
 jrbGcaL+ZJnch7JNRW++sAPLz464GyZ+6KE6FziWYGR2a11vskGF9g5gf8CSeHEmYH92
 P8wnvpVANPS255drkyezj0Be/jwwZSgzg5o5bSC6eaUCA4LMnWlSN0HuLYqFToHvugx8
 H0RTMDcm9m6unOl7gKpNDgFo865nnQP5jChowPauPrLttHx81vRDaQjHRw6R2oOOvgtr
 wjiA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621419; x=1798226219;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
 b=gqtK98cl7mKksTVNEsW8g/JQHfH+jRLFIoUI6hQoBbqk/I3F2q/RfkR0YaAWsgTi0A
 wkpBD1kxEn3SztN/qUbnbraaBNZnfcmh0yq1UJW2fa4PG7KqgJAUFi7/CPwpRr7TdWN3
 GDljzQlcymXeq3MVANoQ7IXHmNX/QOd6rhtz+DhiveSWZFv1LjcvfN3Lvt9C1uUsBm+E
 EMJRjISzHKX5w5Q7Y/S27983sKqEIqtU+chyc2TMJVCCm0QfaVP0e4hBQPcN8iU4uD6V
 kYaCjAuugYq/meNvxO5B9d9tafl8OK1shSMXd62efF+Jh0KhDgiGx4GNCDA89NsvStxy
 ooAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621419; x=1798226219;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
 b=NI8OFjiXhhnKayrcibzLDRcCSc0Xl3AXE/xY1+Aluz3gdorwPuWOEhQ22VHZ00CTtH
 glSTLap0eJBVnP0YKIVtd++yC94qae5ZDmpDNpEVS3G8lo0vOyb+JKvJPqfVLVHO53Jw
 U2GsqBxB7I2H0EbURcyprcCj7/G9bY2MgHtJ5Qahw17mPFXihhWtavkPhQk2+0uNK9sU
 kKvdmKWgRUNuDqvwDNDmu+5MlxesTh2pKowQ/dMmyi3M7nW/6IuWkEOODAM8BQPEf/m8
 mk85Rt62d0Zuq1O8PoG9ZW/1fex1PuV/5yOM97WIPENsVOuMHTvirObX9RQpWN31rR87
 uSIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGh/8QyaKhekHDnNGRt07QeF360AifJpgGFnzaxagSJJ9xZlb2ZAzVaelVcl7BhJHOgVCcPvBxOB6g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1gUaa7br6KHd8g0AnAKZ6vOEa6VbMYdMRAzmKXKIeKyKx+yes
 6GAO7a4QMNt2cT2A/DEgu7Q9CDii5ifti9ziO3RMmSCXUlR3u357A5MGTs+taOpRFbOSzrAX4gy
 bGHzcHSoUpwBf3TCRYaGV0gzQuK196GVSjX9z/rSS
X-Gm-Gg: AZFdTZdFmcxqcz4vtr4ao2DL4YngamGx4Avp01uH5bndFyqREBGjdUHaXSwCfcK0GnZ
 6/+xSvoLPgQ8Uhi+SYfyUjHy3wBrLXbDDGw3n3lJtQo8xdrehkzB6iBPy0YpU7Z/Y5tlPiiH2ah
 tAmn7q7n3G6DiiDlbsDTzGVk8LF3a4RR6RL7iSYBh1VZdBrUtnr/QYbJSVzPgzOfO5y7FIRkyuy
 6IUgqkgq3QVxhAfC8Yl4cUxg7ApF3NxgtvqljXzsu2cfY8OSOYnqHGNLoZJ+aMvTbRQSw8AI4mI
 8HYfG4fU/3xHo3b/dVZtX1FgkN+gOhq3+wMZiMN3jeWLPCJ+mVIVyEV2hUacokAryRUz+XTZhzB
 S5Saw9nKWym+5yb40kGblZezjDwY+/blM0cJ9jx/uICWAA7HoeloNYN57OT1mQbY6H2DWdZP5x9
 K3M6UeJn8aUg==
X-Received: by 2002:a05:622a:313:b0:55b:90c0:69f4 with SMTP id
 d75a77b69052e-5605d04b90bmr52664641cf.65.1797621417968; Fri, 18 Dec 2026
 11:16:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:56 -0800
In-Reply-To: <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:56 -0800
X-Gm-Features: Aa3M54rP3SZwdsao0YfnYabRF405i_aLh8SqOGTq8iOe_7fStgkEt7_yI3Dj8zk
Message-ID: <CAC0gqY4w_uVyfXBUW97pPYi8nWw7uw3FxSmBQtA5-b4PPMQe4g@mail.gmail.com>
Subject: Re: [PATCH v8 17/42] drm/vkms: Introduce config for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:06 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {

vkms_config_valid_plane_rotation() does not reject unknown upper bits
(`~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK)`), so C API callers can
pass validation with invalid bits set and then fail inside
drm_plane_create_rotation_property().

> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));

Please check and propagate the return value of
drm_plane_create_rotation_property().

> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));

DRM_ROTATION_FMT_ARGS() evaluates its argument 7 times; if
vkms_config_show() stays under RCU without config->lock, load each mask
into a local variable once first.

Nit: adding a case with reflection bits set in default_rotation (such as
DRM_MODE_ROTATE_90 | DRM_MODE_REFLECT_X) to
vkms_config_test_valid_plane_rotations() would cover that path too.

Thanks,
Mark
