Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F994606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K2Eo3kNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7485A113A16;
	Fri, 18 Dec 2026 19:18:36 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0C3D113A15
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:13 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-5364d86f7f0so28014431cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621492; cv=none;
 d=google.com; s=arc-20260327;
 b=LairktqFLBNnFro2HipFtYfSvjE/gDMvXN8VCJM9g4YA1GZhrKkxkZCRYGhlr/VLFE
 mELej7weorOeQmoTsFYvodgkoyXYv9sppdnGm+h+bzx9bo9AjFNbc3aFzh5D80X83Rah
 BCkF+qhciKdCnLevzwbsHsUzjGn1CtwokwN3RpWXUumLmVDEH7/lHg6JdgzQGVs01QFG
 VWvxMoYRsSIzFSKzaTKLKFSI7eeUUkpcQGXTmtseSnsRXrGnrlnpGJKu3KdzDoHqVhYi
 3D88x3190aGfVkaB/2NXdKUW4hSUyRkOepBaMb63cxYhQcT6lYWIgcpNrbxs9FWj2XHK
 5rsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
 fh=BOhsoxNEEaF5RoTVXPgfLSDdkPJ6nKKKEAj6mdTqF40=;
 b=XHmzQHb5GmqgvKL+AjB1j7WCNx/YHp7z2u+FZKG0aRX1Rf5Cfp9lps/yt2AhBofs5z
 16f3gDoF0YyPk88ljZtc+P0PSa4FMF72jh6G/VJj5ytyD1nh0NXJMgyEfMrVFc1DQNA5
 SXNLzC+PwRiT2DACkraD0d7ng/4JKEOOdeu1cfz4floCDh47MLUmiRMoNiBgP0ufqunJ
 OjPkfq/W89oO2ekZNiUYvlFWyt6eaDk4ti01YlLKs/ijxlOI50n2xt9lyd2qHOxj/c2Z
 +xFBa4svSHlhxFQFwbD9ebKKGhYENtd52Ycet4mhF/cvJESTxB8ztRYlYOtmHdBJH8ne
 lWNQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621492; x=1798226292;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
 b=K2Eo3kNk3+EitO+tqit4a9ByUddR2DuIWHlc6XojYzcxG5xSLV4SNg6JoWJw1aCFVR
 BD0W/wg0iJnTPfs+leXnMh5jagwwI6rXDEdZY7PSj0HMVXEwgx0iWC9Dhx5IVJdk9w2N
 QTrVh+2OgArAdqjExkJ8V+TR8BkFBboqP34uHyE2McomnfPZ0qQ5Qn3eMITJD0nF+/yF
 mvrrfp3pvDJiqOknOeXFG5kITtbKnppF+aGstPzBOamknSjfHr9jj2i5GgTzztLE9zuW
 FnsEg4EO0p2GmHhg54F8jt5k8BgMzxfScf1CseCh4pDp84aPc7t2HRBVZRC2fEZHOECQ
 +kuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621492; x=1798226292;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
 b=VpA1YRK4MV3dOTETqBleKpRVDPwFLmYx6y0BrgU4eGKpTPB5FcH8KuW0nvmh73BDqp
 a8NAuxTijQMgq4AVavX5CLOBtDWHTga4l5avuHwXpeh7+pCgMooyc3ryhnij0k4Wwuh4
 k5CtJ5F9mfHQcQ02HJ125nbF6+J3LdXaYvznnCp+laT838CJBnm2HqQjJvvkcbde6OWP
 ae8tYEkHYWcjcJm+GHsiUejWxTw3OlDLIcGUM/oFNnmFI9Y2acp+4qU698Pt+7+7bO5Z
 EBVGJWz+3omAWWxbwOafOLsoXVRrozMAn4Y9/v8ZEI+zNstrKPIG9apct+yDUZmFCpC0
 lt7w==
X-Forwarded-Encrypted: i=1;
 AL+hErGHDIZOU65jSblCg2kG7fU5RH1xdwR12Mv6ycrb1ON8M9vN7qdLvkFlesprbZhEz8Lm1fOUmdYHtNs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEA8LUKB5BMu9AWZFQxKB9F0jcVuUZ8BPDZSFlfq1q5wuVMMsLO
 djwj0LghLUX/5uZm6105KSPBq2yZTjKU3o+ISzuaNF3Fk0xI1jwFomN3AhX+z0Vzxo3A9/wk3nn
 mBGJWwu2VLaOZVBkOvLJMuAbhRqHVUZppt375xfTO
X-Gm-Gg: AZFdTZc6LZ6719x74PohQXqEU3Myjh+Hd75fWRDr6yDWZiAqZWAvmlVjt34xRdc8wRF
 U4Am6RGMYILfLOur621HeAoyu+uO9e3rCbotu4/WwFz6uc5nADsh9zJv4OrRmG8dClHgyu/YzmM
 EO57GBYiH1wIVdjYrd44d0jFw0PoF50URCu1xQIbKf70jVVnykyC+fsVw1vyFw8t8n4x+8nuEkT
 uPS5tZPuNcChqkQ/Mgp4wKEbPeNV0hgYMWCaQr77RwzbsKwRqmFKXPhyDvpc3i37k4rn7JUTQo3
 WQ5u3xMW3m0HZBUZkYx04vMSeMGcZQ+Y0rPWwRYi8JEMbnm6pfUOjzH/DIx6r1KnhS84J18kF8c
 gI+ScDLWXLzcMpFc+SqkMtulwXCl6wTcSRNv07qla4kCbKa5rBgjBxWEylSOkQk6e8PnZa53i13
 jKMRxfTphS75g=
X-Received: by 2002:ac8:5fc2:0:b0:55d:137a:244 with SMTP id
 d75a77b69052e-56050a1ebb0mr97368771cf.12.1797621491482; Fri, 18 Dec 2026
 11:18:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:10 -0800
In-Reply-To: <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:10 -0800
X-Gm-Features: Aa3M54qd3WSHSRI9uxhbiuDKoJ3MJIs8fiHhEa4ptrll32hn51034LfWAI50TjI
Message-ID: <CAC0gqY4_bexTgJE5XxmVqPujaxvtp4FJYF56COPH8KgUfcr1XQ@mail.gmail.com>
Subject: Re: [PATCH v8 29/42] drm/vkms: Introduce connector type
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

On Fri, Dec 18, 2026 at 19:28:18 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline void
> +vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
> +			       int type)
> +{
> +	connector_cfg->type = type;
> +}

vkms_config_connector_set_type() accepts any int via the C API (including
out-of-range numbers or DRM_MODE_CONNECTOR_WRITEBACK), and
vkms_config_is_valid() does not check `connector_cfg->type`, which would
cause an out-of-bounds lookup in `drm_connector_enum_list[]` inside
drm_connector_init().

Could we add a shared `vkms_config_connector_type_is_valid()` helper, call
it from `vkms_config_is_valid()`, and reuse it in patch 30?

Thanks,
Mark
