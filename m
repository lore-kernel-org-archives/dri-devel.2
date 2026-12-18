Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BE2606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oXhE+oYE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7E96113952;
	Fri, 18 Dec 2026 19:16:07 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEC04113952
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:01 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-5361e313e63so23521911cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621361; cv=none;
 d=google.com; s=arc-20260327;
 b=Va6UgkB4MlI/7/AzZ6Kmrvkbk3qHCrhKXVQ+9kqEdNbA7oq+abNZryHjWXB2K1S+SR
 ZGluohIoToO6/DCbLinOHt7JMn/tvC0yPEPc+aXCFKh81eURrhJ6BJlggeM1Z3trM7Bc
 HDj45HUtTinmsmu6jP9kuJe5A7yAFwLb4U4HxvHTwfp+9E4Cp1V2d0pWgxB3R8FeUXar
 oYdS/IV0LDq0bJJbyWFYA6zGxznB6Q13TmLdoV/v91JAj+/RS0T8y24Ht189dHptP4us
 9rxMuVT04dEn6fSvwrkUiVt7napnJ4VTnpWKMJpY1Kf7FEWpPX+PthQJCcsf79mV1vSS
 UkQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
 fh=FPGE3NQ+nfjx+VYn8ooS69+xz01ux2a6BG9q96SLt/0=;
 b=HWmIh/TsUX4yqQfTxZ2EFhLxo8J4vH+Q3iOOn0pjWzq5kErGd01rfBL/nc1n9TUV4F
 h5rWzYo+ghV3rCpdYDDXimDRJkBEiV8NROclmJ/hxbYJ04OgWEQW7MF7WuWQ7Zg5whhT
 gJcpRF5VXlGCZOmnmslOJGKIcCVzSfIK+wzG3xVZgx04NpSYCAyPHexbONTl1rB/VPA2
 GGPku+1KvPC7DRrNeJRxqOZv3/kPGxjarubU7J4lbrJS51/UxjxxybS1f++QFuaJaac9
 lUtuwIEMtx/k2FAk3TAVXtz5UpUm9Hf0A2ls3aU+x/pfPe0+Ur606tKST2ukHXj8n9hR
 Hvew==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621361; x=1798226161;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
 b=oXhE+oYEpiD1Zo05pxvAqgfbZe2IfE7CQsGHEcfA0XAfry2moSZ7CGtN/KZ1Ql+NrA
 owCXYaUAo1M3Lk/yJIWrqsDEJOCpri6uFa8CdHCFrlTKsX1LLIGIdNeYin/2ZJqsACuD
 iIbdmXywjYGMDi9tAbjCZTcYQOqFS8CLtVvyH41rsIVDFpspEYPgluxCInWEn5lJX9M8
 B7u40pkJI1myeAa6Y7kvokzFRm5zdgZBkNPh++aQ3+ndPXzbrUQi7eQUyiKoqZ5i8oYA
 dzGBCwNUA3ZQtUsGMwK5Hr7xFDekcefE6tMUrM8u0Jhs6HrrB3mzjDS7lYm/BbYYiArz
 yC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621361; x=1798226161;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
 b=M6GkeoEFZbE1mPJ+pMdSpIHIAQ8Cr2hK70MI2YgHuHrM2LJsD4qmIe59q2tJuG3xjU
 4426yt/EHNPWqu2TJv+8xvwNh6zepCuk3x5bF0h+ZgQw8IfPd5Lwc0SNUxWwcNs3iNdd
 HZSLdc7yXs/TVXVRJD6vnhuoBTSj1zkcR6EZr/Ih/ZLYq3e61nZ1/2RiTt9xoESF5IPE
 kmk9Db114ZOm3V7laBvxk8ineMf8vTvT8QNZmN/IWk51THKg0HNXoCW/zW0kTsSq2flj
 F6h6SJcAAkl2+avOD8nuzUYQSmjvM7Lror7eGNuTdxNpl/koiW9x7jMf3dVq5q16dP9G
 7dcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGzmxJhML1NKQskgt1I4J9iCx/AEUseNIJEEZTojv/uusQ1QASadYsl5Ey5ptzyp6zwcJCHIP90EUs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFxdr40jG4U6rbTXqEF3p7fT5Iyd1agfZ3OH70MlrefTO3ax7Kn
 SFaZ31I8wWlO9OgCZ45Hw60pNByrkB29x8PYLvrrNOsey5pyZ6wvY7xv3EYVgNb9lAdbTqTzMlV
 HeH5G6nEwl+al1BEbCJ21Eo8YpjND6TLpyRk0F3Q8
X-Gm-Gg: AZFdTZdTa69nQcfuJbBtlm8OO77YJ24LmY3c1Aw9vfVkzI3yyVgkXEd029pqPI8PQYp
 SgubkIFbteBYDwfXCLEDfzmbH79dfbs2SO02LIAiDWO2T1xEqd6oDkdtHQc3VUWC3sAV6aL13V6
 dfdnelqZJRUBY+0aatdBYzbwcO7n5d78nVPAxbOHVm0uceiHIjcALfMa8tqIKHyZv4LLL8XqwvO
 dF0/wjyCEA4zwSVEnhBf0dSdSKAP64xiWfdxCIAP8j117CMVAwgTBgc79h6OLDh9dbAqyshnI3o
 tZJ9pRFvC3jk7AyEpIBiYovdyHNJov/wyFAtSjlyNfB/Cb2zBCa+toNf+7rrqhGDn7WFrBOKlV7
 5R1WZTdFifAhxtcRt1m03YQaRzKsZ0wyuWyGjGRKjGnaHIF8jcmFLuRj8SrdBy7HC9ocu8CUTxJ
 NaXFwz8MHK1w==
X-Received: by 2002:a05:622a:1ba4:b0:560:2a21:b90c with SMTP id
 d75a77b69052e-5605d04e382mr54971561cf.68.1797621359717; Fri, 18 Dec 2026
 11:15:59 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:58 -0800
X-Gm-Features: Aa3M54olAubw1skv_JHzq9w65hOGo_KUdKCvtSfQGjHS0CiUchRNS1uPKbvxr6I
Message-ID: <CAC0gqY6ND0nk4gDRNWwAaFtoFxP=5_wVkE9SRBM36QLYYoRc5g@mail.gmail.com>
Subject: Re: [PATCH v8 06/42] drm/color-mgmt: Expose
 drm_get_color_encoding_name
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:55 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_encoding_name can be useful to display debug information
> outside drm core. Export it so it could be used for VKMS

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
