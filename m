Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0DD606A684
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hTI4mwM3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B414510E10A;
	Wed,  9 Dec 2026 14:37:41 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93F7211231A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:37:35 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso702970f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 06:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796827054; x=1797431854;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
 b=hTI4mwM3SVU9OvLXzt+rn0pqtwqSbBQ4nqQjHYuKNQI9919OvpnBJcX7ikTQxPQlIY
 idlRMANHITM4Rvclx3G0IOQYtbVPYcBTJ29zMdoOVyl74lp81fmwHNC29Un+gvRWvvII
 vxRAP+xVIj3tcRkST1Fl7zjQigJx0ltbZMeBL8nmWK/wGCFsFu2KN/vYJqsDVfDPl5jS
 NqYrB55gdqE+P1mzJdAjlEP6H/DjFNBIXIoKhgoWSLFgkJULb67VsYiWR6hzBw57Id82
 ZeY7NQc+XgweV4vyCQQ+RaRVVoLp9mb4b4KR4vrZyhN5f3dGyKro2mN+2pgEX2MwTvho
 HsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796827054; x=1797431854;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
 b=ZwRSq1wKVQZeV190yfbDigBPl1jvM0SumobQwdLt6eOHJj1RkqExBnJW/KTN5lZ+85
 l9rwkUVlnsfNdUq3GeFy2r2zO4dTE1plVcw9/DE42nblN3thNv5YMk+IMWJT5UTFoneu
 0arxkEsCcjQflTNUMrK5NE/3qypwfdnpmXesxlW+/azLO3EEyaI0TeQ9RHl0enBl+hy7
 bNuO7miAmJ7mQEtPPD5xyx6hkf4v9DPv2woH7OM/nxCWB24wClcpRqqmYwh3/9Bx7isG
 zKoSgQ5zYDNUZj80ki30Br9K8zqgrffA0RHB/QdgmfyjRj8ZUND101hxiICU89ja8fkr
 jxCg==
X-Forwarded-Encrypted: i=1;
 AL+hErHpMp5mH/sEWP6knCooMg1uhzte93p0EFOJdVYv84r8wcApPQVY92+latI1JG+rDruFs8dU9tgfB8Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFh+YbuBRkImORUT0yxW4ehZX/Vgv/3sRV4imP5FhpmdM56OKiu
 nZLCvM7DXMNxdPaVRFlC3UAhOioyd0ragqFP3+tPsskDcos89DE4Oi+K8SWlPP+vpVM=
X-Gm-Gg: AZFdTZcMCoUfU2A5u9RPZm1mUdTPkFoHLCHacyRkGxUeqNPvCyKyKCACVWInVacQVyQ
 UwauDxwpgFWOlFrKK82FeqdSO03Yineu8c5huV5SU8JNUBURIFpzelTkqOiOwfYlKGtZngdmMg1
 mtM3x21MrG4fOYdJFeLCc87EnPPSw2Tkcf67s6qqtVlsOyeAF78kzcGY8iZnq3wAQu25s4lUma2
 zRG4DEnlnTccw+XEUT4XObqSaFo6x2YECVUuCJRkBlrextqO4a14Z3kVPfEtACTq2WHcRkNqnMB
 dJMo4rVMyECw5vcSIuxyDffueO4PY+JVrwR5oRCpJ0TTSkDK1aoFPVw/9IolW/qISgwbaVFSbKm
 FmDZGULgCaaRxqNIkoD6v70mgpF2x3lDEgxXEvcYkkrWkx6B3ojWcpi/YI1Gq5PGt/VxBSBq4gu
 UbvIqzQSXTxv0IbTZRgE7X6zBczVOq7MjB6r2ldj0GlnxesCG6LK/jZ6Ee6Q2NdfL87e0jR87VW
 nt2of0PwUk7ddvTEE10KukEofKFrWTWAUCRfSkuI+Ni7/hrVi+TfGAOGj5GKivM1QEOqKmnSRqR
 iwL2WFT2ISgmMtNNkXCsJPTGav01v1ZT0PwNsQ8+I5b58g1T
X-Received: by 2002:a5d:5c84:0:b0:4a7:b8ab:df86 with SMTP id
 ffacd0b85a97d-4e04c9b4bcfmr5061938f8f.38.1796827053694; 
 Wed, 09 Dec 2026 06:37:33 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a521b70sm7080997f8f.58.2026.12.09.06.37.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 06:37:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 0/7] Clk improvements
From: Jerome Brunet <jbrunet@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
Date: Wed, 09 Dec 2026 15:37:32 +0100
Message-Id: <179682705202.3916230.191731446262150517.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847; i=jbrunet@baylibre.com; 
 h=from:subject:message-id;
 bh=/uK84nH/wBunmLFWMTCL296BRpwQ3gLPJS0xc3Hg39I=; 
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS6WsmMVx+orbztPjOpA3B1+81HzLZlLZr9ocmxlV6J
 3R/iwjd6ihlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzk9lZNgkelbwU1TX5IO2
 szabzIzxmLll6QG7iYZZX/fOD5+5WX8BI8NhyYhd1b85hE/NDuJvOLP8rcUtl4C1GxVu5v6apur
 T95UZAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 17:15 +0100, Danilo Krummrich wrote:
> On Tue Oct 13, 2026 at 7:07 PM CEST, Daniel Almeida wrote:
> > This series contains a few improvements that simplify clock handling for
> > drivers.
> >
> > Patch 1 converts clk.rs to the kernel-vertical style for imports.
> >
> > Patch 2 replaces OptionalClk with Clk::get_optional(). There is no struct
> > optional_clk in C, and Clk already allows a NULL pointer.
> >
> > Patch 3 implements the same typestate pattern that has been used
> > successfully for Regulators. This is needed because otherwise drivers
> > will be responsible for unpreparing and disabling clocks themselves and
> > ultimately handling the reference counts on their own. This is
> > undesirable. The patch automatically encodes this information using the
> > type system so that no misuse can occur.
> >
> > Patch 4 adds guards that prepare and/or enable a clock for the lifetime
> > of the guard without consuming the Clk, so that a driver can keep a
> > long-lived Clk<Prepared> and enable it for scoped sections.
> >
> > Patch 5 makes things more convenient by offering devres-managed APIs. This
> > lets drivers set clock parameters once and forget about lifetime
> > management.
> >
> > Patch 6 adds ExclusiveClk<T>, which holds rate exclusivity over a Clk<T>
> > in any state until it is dropped.
> >
> > Patch 7 uses it in pwm-th1520 to lock the clock rate for the lifetime of
> > the driver data.
> 
> Except for the devres one,
> 
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> 
> Constraining the driver facing types with the Device<Bound> lifetime is fine for
> me to address in a follow up series.
> 

Daniel, would you mind resending without devres and pwm change please ?
I'd prefer to apply the series as whole, with its cover letter.
Thanks

-- 
Jerome

