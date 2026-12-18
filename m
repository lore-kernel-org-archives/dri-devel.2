Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFC6606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHZyEpEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6492D113A15;
	Fri, 18 Dec 2026 19:18:26 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A167113A16
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:17 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-56026665960so29603401cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621496; cv=none;
 d=google.com; s=arc-20260327;
 b=jvO6M7YlLJ5OL0V0tImxify62R9kmf8y2UoRulHd4yujBzUr5CM2fUUpmEzkaOTsFZ
 k7G8r8mWpICAHESIasNGAUFy+5Y+VLGjpxlJ0lhIVMm5SiS1QIN6kw0u0aLzV0qZuqhL
 Fjsad0wk/c6GqYBLYNS84Nkp0vLRItCdRZ+IWJ3K8DpBs6ORlk7/mIwf+DKjbWtDhLjp
 EE7EnIjs4nnI2EhBM0xjFPxhEcoYWxmz2mx+XT/kl8rgC2vX5cC7Qn14/BdbI0GYHZmW
 Gm+6YmPWuztNm6Wfg6GH/+4SWA2k4VK2onOiZZC9xtQL8CD13qM9PyJvVubbfKmA5C7J
 Lalw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
 fh=uPVSoNUgJ+2X08awtn+pbLmivwn5J8sSYUB8SsaGYXM=;
 b=CpRWom8LYFBPGP3Ey3Zs+X5oyLJoyvET6bWRx7qkbfrPmcASyvqtru54EAgECBnIvO
 JCNfavbkvGNyyZ+6ZwJLpTjihYuX7Aj6kzg4vx0H0TC+2ayyE90mnUFYCakDszj1CD7L
 FhJNc/QRNheoCVwWvWDgloyGLDRuqMOR3X4kvxqSOGPWk+3laJf8Xauf7ntJ9A/H3gID
 5uPuKqHgZqytPHFPqpHNkG+817TmyljtsiWr7QP9AWwlMlF72wF8cQZZUw7v/gcVEV1Z
 wLU/XGHeN2Bv8sHy7AbaM7ymlJsL1nSsgTpAim1IwJbBqx9Lf+qnuF3vxBgiPvbImhSm
 iF/w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621496; x=1798226296;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
 b=QHZyEpEFfzM0RJOIDM7bj1OKg3UAfJEFW25Xmk+arnXqxSMNTocmKDXzkgm3cznPt/
 e6uv4BbuKLDJOsTa8Qw5mAPKKMn+/m7Riuj8EItPdomq+o6lVRA+7r0eVi4IZ2iqLELC
 S/QOK8XczRq4K0HwsQhmdBtHRkRehmqgjPOBzhbHJvaIfcdcjLQQY2R/Js+Z+Mpt+rIG
 GlTHsoqLi7RHGN3W1hozq3pORuwiY83/xvz7P/5YUVnCTKPYFKmvQyRHo3lxdh0ijo3l
 VS9ALq2DPAYmqXI5hHMu4D3zsGebZuQuuJQvqGz38pTRXw23NkfLCThQ2+sdCsaW9enJ
 g1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621496; x=1798226296;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
 b=Ui4rQLCrCo7gY5XLk5HjT8EwOlf6wUZSIP+ugXsrj5isRNZAF/X/S6NXB2tWxYOJkO
 /5Ze+L06N2cY59ym7RwLw6rGlPXpkO+HNjRK1ok75XtDMzFokuPwiVoGpYpjyEV9IlAD
 RnbGsO7nXP8Hm8ooeaygG+cFEhmYcyzZoI2AneYSk1/YKN0DepEWEdySlAI3uIYO8k0n
 tHnpewx2TNHuTkeu2fAQxTpiTpd2Xydj2o9VxNXugfwoSblXlapMHKwuJWqlanxQ2IP3
 uLOExKwKvlQ2vZmC49+iNWe1bN2J0r0qaAP8IzWnj0HzkrPDw6XfOUXmFXG8AOAmGktM
 QX9A==
X-Forwarded-Encrypted: i=1;
 AL+hErHau1XwBgCBU5aczS28NbYX3F0heB0tKC+ZJ5VCfmgnvHk7W+wKJYwLFMMq14Z1fHUgb2YxrXu5S9w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFcwiMvGUvlomU094Q4sOslPT79QOE0BVGYvLXTQ+BkwIOn3kZi
 +ksE10X6Zc6EDFrhCvaXc64gtm1exTSuZx803ozN2dSYP3xoA35HhtUdguEsU/6tvyvOnjjtXPi
 jrikBqKLTZ+rV/Re8gkyWwfOGr0Xwh5n9uAIegnyM
X-Gm-Gg: AZFdTZfX9fpng7Nt58Ef4e1csqpFwBfaEUgCZoWGmwk6g7vKUedt+zLsgE5hnJYz8tZ
 +bsV4StU9Q9/2H9XpOco2z+38/8ytAqOAdzK4WFHqIlXSvrBEVCI/678nmpfYOWEkp7qOP7E3mR
 1aEvzA5DY3voKS0Ap/YC2LMntc4Rfl24jSH17+N7bh9E3Td9ufvzQEvhbk+NKiFerbitTxQKuRU
 x1XaEEu7g/8GoYVoNaKvENuSULodoeM7AyVKv3PtObVYR/f36cnmU+9K6H34MZS9romsEL56MMY
 pgVQHki9rDDJHr102AvWH1CYotALcIyE1bj4pKE5P/LmEwupWGRcvNqOwEG8LGo3Ff40FpbqE/C
 4mfa+eLOyxUb7a/f4wfaJoIVeyg+FCuQzo/i73KekCOf5IJ7StG6fV+lBhiGxZhO3zKoBlwd1OB
 FvvbjwLQUc3g==
X-Received: by 2002:ac8:5745:0:b0:55c:9b4f:f362 with SMTP id
 d75a77b69052e-56050afbfc2mr112122311cf.34.1797621494909; Fri, 18 Dec 2026
 11:18:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:14 -0800
In-Reply-To: <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:14 -0800
X-Gm-Features: Aa3M54oD_MEF_KypbZcDuRHmnews3ebuJc6cIQ62IbaRLQL_U-AKsxtxETshKUw
Message-ID: <CAC0gqY7L7gdig6O6kkDFXjRk1aV6Do4TwJd+Kvm4=YArxmHSJQ@mail.gmail.com>
Subject: Re: [PATCH v8 30/42] drm/vkms: Introduce configfs for connector type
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

On Fri, Dec 18, 2026 at 19:28:19 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	int val, ret;
> +
> +	connector = connector_item_to_vkms_configfs_connector(item);
> +
> +	ret = kstrtouint(page, 10, &val);

`val` should be `unsigned int` here to match `kstrtouint()` and avoid
`-Wpointer-sign` warnings. Also, reusing the shared type-validation
helper suggested on patch 29 avoids duplicating the connector type switch
list here.

Thanks,
Mark
