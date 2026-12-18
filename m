Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908EE606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VMyXrHA9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5CAB113A08;
	Fri, 18 Dec 2026 19:16:43 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B4F2113A03
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:22 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-53664b4860bso22890621cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621381; cv=none;
 d=google.com; s=arc-20260327;
 b=IULV1RxbYy9aSkHmU30FQEKgdkMJSylLMIwg89/DKq2kbEWEsJ0uBOkibLHkWQ+zUf
 9yD1gpzX1qpZ+iLsd3XpFONTjdxIk8Kah+cxqtX/e2qB0zvRi30BZR1XaMkO/FsKKFD7
 lP5VKdZe2pRelaWrZDPSajhrlm9FHEAkVoB32OW4aneLo5ohy7PIOCxhDXc3Xc7V2+Hq
 LCtSXFBzV7sD+1wceg582+C06P1CJrvhMCIrqXYpClaH22cwYjyXypxvCCHdBWpSpgdI
 70AYjSFGBKTSRhZVSA5Ji40UGptAOv5GOwVeKNeb60cfIYgT+0hnjMWo3Ix+Sg+Dxv/E
 j3UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
 fh=w4V5rFxzXvnObuTmFas9+3VVJa27MNILb8VpQw53KJ0=;
 b=m8GRYbkWvnJFpERTa0QfU7MqzOIPIxuMX8q5H0t0V78Fg/49hCi5urKFoADa/kEnhw
 qhS1SN9OnMspS16lZ5MPYGulGrWOCBIGAZxX8UuoCbPzl1J0JxgsSxfb0x6i34nKHjxM
 dAVll/RlLkLq5ijIvm3g5L1m1ektah/1o/gvZL3NjnedD2YqDwZw+yPAd7w0tgyP7hUF
 s6bYIHNWFC1W1gu4TCX8rD+4Pc7EMNmrVMxegrizFZIJ4BzhCiwpbVbLq6WgSNcsI7jQ
 GPXDVQ0FXs7DsYjUIWSr1iizGKP+fsp8MTsuWMPq065iOzFiHvCM25qxS9UCAfqG830q
 JZWg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621381; x=1798226181;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
 b=VMyXrHA9LM822oD031dr35pmb3vh5Nfwax7szfjN/8RwICQvEGmfcsBW6izzUKQmNM
 JxExXSP83FR1RnzZwxuchqbKgUiR0IWmMQ9Q6ElVyarQLp6qLA/bqq2i4sFCYl0zITxc
 mRjkZGEHNTVFmiM4jhVxu97GmmsfVriJSf77Lq/VdZB54TVil9nIUNn5Z8PrUCbKGtt0
 8akzBzC1ZfZYppKgQ12tKUoipWnGqoA2S+Hr7C/NBASvM0SoCyfaFEnk8BairBX2w1D7
 uLxuztQfgBrSkY6Oo65kViGwr7OOFGyn66htr0j7tcu05X90vxz7RSGdO6wusMa7i9Yj
 l/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621381; x=1798226181;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
 b=wnZ2JNZDf38U7Dfr5OZsCvnmElWrA7FVeQ/4VJl9GLIEnyIxF2ctZoFOChHCHSblC+
 c9hom9u2XFTtuxD4kCX99VARf/SflGk6oQOQjKk1QmLBavlEWngde57sDupJL9Jl+3SN
 njEWVUGS7Z2aVGV5oO1mbMhn8pEN+3Vj6s8dOGmToq7mFUhpzIqnrZUravSAxKBWgt1r
 DWDntV1vajefyBWf0IfLi/I6hT6/G9a3gAVBv38Mm9fUD8nUq1jAtVJiPpKX1dfDDecR
 FskeoSmu/ysSitqCNxUE4wpfw59npUtuCYS42cnINKSmxRZp4wA79YdGIK6093K8VoNt
 UKlA==
X-Forwarded-Encrypted: i=1;
 AL+hErEudqddhfd8AgavpB17OWtepF9hKHB7aduBsSBkKah/4zn+g17rcD+iDq0/2vNDIz+JNhTqkbMW3Bs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGUHhik6W3VAvOJrITfEuILpH6DqlWg2zkMunldMbHtIv1frC0g
 /ke3q9Ipp4kQkFFhdqTpFlSMwkfaVZ+2lJiYcQdmb/k8TqSeqZViK1yOQpalXv1HvGtQHocYVn+
 tnh1IAeaBALPqxfGDOJbGm7/2RRRJ2Ck07h4QFuJt
X-Gm-Gg: AZFdTZcTHzsm9cJXx7Z6F1flW1t53kbpl2UsdYtX64I33b0oVjMkPqbm/o3IfJXPmoN
 BWctSUNH72I64GghC8PI16x6Qw88HuDtnEcBn+sSsakU9l+5Bw1ZbTwFORkVszOuUr3lWH4BZFw
 5uFxyeIu3xR02PmKWkbu6Xdc5jonDwRrFQEgAwqi4vq/YL5a/83xddwmAqNSlQauoAcUNTfTuHw
 YytrB3MLWsrkeC+Vnc83lP9BaogWwIspLmtH4L+BxUJPqBj31qvyDmV8zaEgVHk3hHRs26WJ1vf
 pKECIoiH1xYHnoAr1pTBbt7L9YwU+ThY8p7zUgIVbmurHqCzcVlP8mDFuGJNrbcT+/b0QAk+61O
 spQv63vRUNOoaQsw1PySwMUdZqqJtmxUb9jup/SmXBk4HWIEgspKkx1YwSP99m9oEfaDv+Us8Ig
 HhttQhgXHu5Q==
X-Received: by 2002:a05:622a:8d06:b0:560:4613:df1c with SMTP id
 d75a77b69052e-56050b13c37mr95072681cf.68.1797621380922; Fri, 18 Dec 2026
 11:16:20 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:19 -0800
X-Gm-Features: Aa3M54pQ4pujNBrGYoaN3U817V4E2dCNhtKMngOUE5lu0TXSxnUsv1VsyI_UJog
Message-ID: <CAC0gqY7HiS43Fny5jotajXZdCopeXTY378aNfGKTJfZx5OM6ww@mail.gmail.com>
Subject: Re: [PATCH v8 11/42] drm/vkms: Use const pointer in
 vkms_config_get_num_crtcs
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

On Fri, Dec 18, 2026 at 19:28:00 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> -static inline size_t vkms_config_get_num_crtcs(struct vkms_config *config)
> +static inline size_t vkms_config_get_num_crtcs(const struct vkms_config *config)

Assuming list_count_nodes() already takes a const head in the target
branch, this looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
