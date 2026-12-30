Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E35F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahbeNEGS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2157E10EACE;
	Wed, 30 Dec 2026 01:05:08 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F16E10EE67
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:05:02 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so44473395e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798592700; x=1799197500; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JQARRtSk3xbdskuyC/uPcUZ6PiacXMDyja6YF6HftEo=;
 b=ahbeNEGSP5THaCDnewER3JpE+p5w/ILH+z2ziopQAQ3ZiPGfWLOE79s68qPxAWTGad
 3r2YL4FvvQV+VfpMP3pF/Rxn7eKuQtKZmOBjN6BlD8csv55TZKjaMs+t0HBjW66X8SMl
 ULtpMw0HeTrT+frVJAsUmeHvm+HCmPbsevx2qQxqPy7OR4PRSuT7YWDKdpnByno1yKlU
 C7uTX9MVCjBu3pXJL6isQ/8cB2bdcgjN1Uz135eOsFKdn2iiKIsUzXWG3smua4IkrUdT
 3D1x/mP8+3f27qiTWTsM7DdyDMPyfY8rD5Lj8ql+yGivsBvqfLSr/CusG/zOZXrlNMAP
 DZkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798592700; x=1799197500;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JQARRtSk3xbdskuyC/uPcUZ6PiacXMDyja6YF6HftEo=;
 b=XzaU03hXX94SHCdB6bTWFZNzgTuP7dTPdJzaDTx4lw1EvYtttvZ11oGq5rLjF3eS6S
 qoxJs4CItqroIub1ezdSu7LlZNuSJVdBmnV+axFeB3mcnmMVOkPyHuwYRYaJBD2+qeS7
 Hg/aYzUl+/sAgGho12LHW8HsylaUuSo68CaS5hGffdyxyvrrrr+s9o8hrUafIO00vWD6
 DTdIZzcg8Dy/KYkWE164onZjrBeYpyGEIYS9XNPQ4mk+S6WMD6gCiIane/cVeDT5w2Eq
 DH9OHS7K4tKitgPxkrlZaoE6aAnQo8FHdk4nONen/Pkd7b4hb/ttP7So8fzf9+D6GpHh
 79Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErFHklA9rcisZo32UfYp0NZGq1EB1vPxYM8EPVJgDUfdhTGJVdBc7bDlheedVorewje+uu0ozfw4Z3Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG42sabuegAkz5MnUJ9Tl0F9d1A+QqvZzK38ARlcWYWB0KPs+O7
 fxvsn4Z6E6LoxYBDDLAXqhVGz2F6ThlXH2lgwHLQJU0dBx38isOCjICnzY9h5NjK
X-Gm-Gg: AZFdTZefTy+zDZZdMq6reY4pNKnYwiBtrvMC5JChkoAKjgyOzv5SQc2lFJgApkT61RC
 HDRjarRPElGV9R3h2IcPdyZ5ekoyZXXhLio0ZWtbqwM1o7Sh27HAu1bVxbR13eAs2a5wnNXCmbT
 4FCypput3vuhbgr2ENszK1m3Vwwei7nQ2fHKdW/0VzuodM5SBbZg6VnvAyCXg4TNkLa7hGTTAHQ
 2YmU/a49DOif3r/XRvmwqcuahayWXQSU+BbTdbzc7OhLO3KliHYLbYQqb4IYE23FkKqvJutETLq
 S4DZsCj+57o9vX+37RIfg4js2BuN3dMS+o3QCFZPx9TlIQn1pI5sI7Sdlce6Auo3b3wpEilL755
 QDSNXesEV9Ks9zcnHcQKahDTDJALAG1ZMGIWPTi3ucmujBSfdSjM4YxrGfl26lwnijLaPMadPb8
 d4AZeFwpEQYyDuEEWEkYablfH6ipEAfeflfYmNWbKBr0dPurp5ub/Aheqr5WqSbf54WkrpxqIG5
 77UjWLZl3TV+EkXkpl8F94lYSKf5LFulyu5dwBxB2OMYIhWH3L4PPuggIsYYyAQv/Z2evI9TT4q
 4g1WMsIS0CnvXHLiD8BZn5UAQSuUuSViDdJNj8Qo4zkT1uP7zmYRy+frxCtI/A==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id
 5b1f17b1804b1-4bdcf8b89fdmr407590325e9.29.1798592700531; 
 Tue, 29 Dec 2026 17:05:00 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46fbcbdsm358785175e9.4.2026.12.29.17.04.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:05:00 -0800 (PST)
Message-ID: <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula =?UTF-8?Q?Seb=C5=91k?= <gyula.sbk@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
Date: Wed, 30 Dec 2026 02:04:58 +0100
In-Reply-To: <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
 <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-29 at 13:54 +0100, Gyula Seb=C5=91k wrote:
> > Can you give more details why? As far as I remember, retry faults
> > used
> > to be enabled by default on GFX12.1 a while ago. They seem to be
> > working fine on GFX12.0 at least, so I'm very surprised to hear
> > they
> > are broken on 12.1.
>=20
> You're right, it used to be on, so "always" was wrong. What I had in
> mind is f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1")
> from
> 7.4-rc5, which forces noretry=3D1 on GC 12.1.0. Its commit message just
> says it "cannot be properly supported", nothing more.

Could offer more information on why it "cannot be properly supported"?

Thanks,
Timur
