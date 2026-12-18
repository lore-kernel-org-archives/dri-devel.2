Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F8F606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Og33UN5y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C9E110E800;
	Fri, 18 Dec 2026 19:17:00 +0000 (UTC)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com
 [209.85.222.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2701C113A08
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:30 +0000 (UTC)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-94b0361b7cfso222616885a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621389; cv=none;
 d=google.com; s=arc-20260327;
 b=r763MUOWYsXZ8o7/tHzO8xK5bDNaRVUqg4hNF0FuWfQTNEnJUwgNPDeRO/JllFERD3
 FczQb8mXcpZIaMFlv+IckDE7sSQnpcw0Azd1mbVOfvf3B/MWtvWxhCfLQ7uDi/l17WwC
 q4rGZ2O4tFquEgrm4/f2yS6GLLsNNvgViSChWKWnjEyT3VwBwjcwehplp6I6Q3JZfCYS
 LFuS0Nz9kd5lQf/7m1OoGoAUXpj2fqNX9LXKkGlK1IybInMn+92bKNh9hbzwUsls4Lqz
 BdfDlMTvEpbkR2OGSSO3sSm1I+HmZXEp0JwswIIfgFkqql2BoO6EPl4w5NrRzqZZoEDq
 p2Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
 fh=ZsFHiITjByxJQKu6dtII4vkiZyTPcbZc8J4yz41QlZs=;
 b=SM7nRJuByMmVN0Zow5wLm/Pv1PcEuU206JcxEUQfNM5uC/XvSRgsdi/MPwQ3ENkAT7
 wAwuJ26JeMyiDZctRLxdrQfscV4RLbee8IXEEXbokJFIr0o3tHUspHypwJNHadjr1UwR
 tPBnPoUyjhkHKHCAabZryLsgxtoctxsmDrsGW/+Cb77RILnuKk3HZDC+G57yreXN9N7D
 104tLZUgLS53qDUoP9OGsKiNS+bzuEnPot26/O7svS6nQkvO5zVLhbxMBHr10GYxD5ai
 vQGxzMOVCYnLws6CIYXsOdJEVOJNv84IvRd53ew9ojzIbkLWWEmO1PTk5uWAy5r4Ozdh
 bktA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621389; x=1798226189;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
 b=Og33UN5y0uiOfAltvFc9Ax5RUWXlHS8JUrgTmcmMAuWArPy3kwBXlBapNd+y+xQ7Fq
 Dva3aWJWTdPHo8Sx27RbLyuqtAicbR2fEJHmmwXnMg/oWPrmWiA1X9DSy22knBdncNu1
 8rOlwalykEUnLsCUF30j4cffhb7I8dpD770wPirZ4/z2qNY0zC5N31t0bse7Udf/dApd
 NpEXqTCLZLHsIeCiVVyQpJVh9e7Fx5Z/7Gz5EGXCAvFCSMhtwl3IFpVyUKEba0424wB2
 8BqbBLhvmq7MM7Zgw6oYQYob2yHVaJFZayzlznOBqGhnlrFIi9dG7qGy5RcMcaxft5GS
 xYRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621389; x=1798226189;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
 b=oXbiIoN9+FCQ6OFF6NiAW6NewAzpD7qCL/x8jrSo25xHnCtfeZT03qP1KqOpl2vbVV
 QydI0fWV0lHTcIw+spYX1aqzqGMXXvmtdt54K6xg9lFcBxnN+nU12S7X+jZ/AKSJQq4W
 tAtcbumT99LFCymdJyoiGe6INkpFFTQwrmcHxzZC9YCi+fe1lP1uJEQV17sGRbAK/O8E
 3zxhn22856o0gq4v2wKEr/DbLuOo5ohmid9GucbEOp6ftjHQsOavk9hPiXNh+ywtN3bN
 nTGlrkGT/LqyoWymzegp3SyTJ3O3b7Wd8AjlhMxS2KyIsKMJB09S3612HVCSRkjHSW+K
 /6XA==
X-Forwarded-Encrypted: i=1;
 AL+hErF46+qorlnOmCkH915SU8mOIIzWKJTGcLcV3v0J18ItYSsxQO0ezYj1hM4/3egI8VLbnZCS8e9LMAA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHuTt97czk4+8QskP/hhORmELi26CYVto+oywH95v6sONh6Kq3j
 TxHZyYRgqQGdSFRMwz7iyAeIZxLH/6YRScNVI1ko2McUMv8UiZquHs5ZjltohRfACjzJJLAVRz8
 c+vm+5eMs5o5ZgEy6QYXPMo7W3xJW5vIoENs7ir2T
X-Gm-Gg: AZFdTZffxBJA84SmKoi1JyusyJKPDqEaNObsRJ25YBdDg9vDMNEX3bud0s5eXy5bHYw
 EiLftNeiYCBERzrsZLn3MWDh64qqF7l43hpih0BBd7jDuEt7DBRtlNPsNt/bzaqxH4PL5cPMsc2
 UL9DeyoEgH7Y1pVRNif0MkDQQ1/XLc7nyYuuIGEEHOcjp0CQ1ubqVy8PYMCkeclpT+ci+RR/STu
 1XvLdl4itZblldwG0IJ/XoIWFATfFpKSf1jtzefyq86hB+Ryb+JvxxLOK5WrI3mx4RUqE0OJADV
 +WOiZa6oEE22paDPY29nv4v0t5kh573OluZk7c/tdN6v5/RFqz0YnT488846Evarv8uzXbiw9WY
 H0v3bDQ/8Zl5ewbVVQNVD4nvJWdV1QEntcH9kaUkzMBl7uS7017roJUtDXXGZ3ZyzRmvzdv4yzk
 nLPQ3BsaERYQ==
X-Received: by 2002:a05:620a:298f:b0:94a:d8ed:ad7f with SMTP id
 af79cd13be357-94f13849be7mr1059105485a.70.1797621388463; Fri, 18 Dec 2026
 11:16:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:26 -0800
X-Gm-Features: Aa3M54qEMfR3Fd4GYDMDrqEzaeWSlMlcEWK0WCgWWuDrYx5X1nwewxeHXJTSzKE
Message-ID: <CAC0gqY5px8GEuqogy_=QA++faCAvUU=51Eo9QrNMKKLiZY3fxg@mail.gmail.com>
Subject: Re: [PATCH v8 13/42] drm/vkms: Add KUnit test for device lifecycle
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

On Fri, Dec 18, 2026 at 19:28:02 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static void vkms_lifecycle_test_double_destroy(struct kunit *test)
> +{
> ...
> +	vkms_destroy(config);
> +	KUNIT_ASSERT_NULL(test, config->dev);
> +
> +	vkms_config_destroy(config);
> +}

vkms_lifecycle_test_double_destroy() only calls vkms_destroy(config) once,
so it never tests calling vkms_destroy() twice.

> +	/* Last reference: connector and configuration are freed here. */
> +	vkms_config_connector_put(connector_cfg);

With the refcount cycle in patch 12, this test passes while leaking
config (nothing asserts that config was actually freed). Also, none of the
tests exercise concurrent threads (for instance, toggling `enabled` while
reading debugfs or running connector probes), which is where the locking
races live.

Nit: EXPORT_SYMBOL_IF_KUNIT(vkms_create/vkms_destroy) in vkms_drv.c are
placed above the function definitions of vkms_create() and vkms_destroy()
rather than below them.

Thanks,
Mark
