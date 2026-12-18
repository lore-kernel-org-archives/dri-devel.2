Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A840606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dfir4lfj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A51F113A1B;
	Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 909C0113A1B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:38 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-949589c1495so204713285a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621517; cv=none;
 d=google.com; s=arc-20260327;
 b=hHsEIse63CuIxNlJRlLI7cf2YNrLMCjnkLTWbWcoigTAG5BrCxUEi5/C501nwBFfeE
 XHdU5YSr8F0B0vcBBdGQ61i2/9CHvZ8cSPR1RRuxHbNA22Gu9t0LU2i7cOAgWp53Jk9W
 E3Ou+0+U/ZtM7j1pzh1hd0SSqUOpWVggYIZ4+sdumqClNSziOKQjvJWKw27oiQR0v+4g
 FGKGDHWCIhngfcCuxKRblJQXBdxeea7/2N7Qe3rSt4ijBh2Gi08tp6Eq9ktfwsAS19OU
 Huk3/QcRAFH7sFMGv2F/ODjo4HI0fAlecV+jegNuUQ1VzFkhr3AhPOMVqi69FS6r4gDU
 BMuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
 fh=OsRqJ3stq2dzxGjOpPapIQ2LtWvdHMMoMlSU9Q1jd4U=;
 b=IKBCw3vxqdAWykw+cIj/BDOGWXMWAYONJyvbK/bqCLnjqNPHLVDL9cM2/ok/lNlwhQ
 QW2HVAr4uAAqvLl47T5uL+/zVZc/GsURFZbZxjwAGEo0BBWXPt6hVmRHBNsGExDxOvho
 OVynXT3FUVIGL3Srv1VdICJQufNMBc9Bxtu82WOfzCOMPfarR4JNfVNw+HO828v77LrM
 ARAyBdP2jBsaFmDO4MQF+CJrwYP7XEYHN4VrOi+0aBR2lVlKMPigJZTJMFc935YWz4LN
 eqSY77iF7baQKv6O+ywTya5CUBc7LKNLfeMPdH5D2OpI5FVIPhNfx6yeMxzExHsyQMJS
 GDjA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621517; x=1798226317;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
 b=Dfir4lfj2dSZ6oDy03A26ILWCTo0igc1QhYgzBquJDcWg6VIDhM2xmR6TU2XaeaGm+
 aGtxhp7yWBCvaO6UMxfBqju0UAxKJ2cTrKjBtgrchj4vj79ddOtQH8t+ibjRZMUA8zdo
 4oUV5obw+jKj3qWAQkyUHabMllz6/VgQXTwQEhifYrtns75h19fdD8Wg5991ADSkiTGM
 qi3VGuCJkkRfEke1sdw5yHCvyq7axrmiprPHw2kB/Cbu1aryLbaW7g/9qYHIClYAG2XR
 JSrp8+p21eUSTVeU2KYffH/lkVk/txhez7GPkCaRh+20aEagA7ns/1Z3gh9KhEW0wFAn
 PVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621517; x=1798226317;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
 b=bapY8lwQdpbL+e0wjNkj1mS7qc0DlpPriFI67E4pz+uMoRhPF5ln2FWu545ydVDTTD
 +sL+TvIeue34XrJejSFYGAueMCkiIJHgjmOTuH0pH+FB3Usg/JCqdSlE2Ti4ihx6Ofh/
 jxcwJIGw9sajYZUSVCwvKH5nImkZTdgz4p3hTuWqTlbqeZqzXW5I32yCVUwKOz5IbH9P
 zKTErutmJnNxV5I9I/fLM/TKDrLkPI8QH2YCvImz+cJ+82cZV6/72cgflEj2/XD/ADiN
 PHHPdRVdPMWDk+0l2v+Gun1kw8uQSEVDQVUQRCWL2gEHTk/zgBMkCYm54rbf31QXkfVr
 ToMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHHLG8VKt+CCGNDFgmYqKNWeyQObv1oJG6Yxd0i4LB7nQA0yTBpqnyC8x+3Wj9COu2lRdjHO0DQlS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAjjYpFhpxDBseRIOWmlXybbmPvP9Pnyp9MxgzyNZ/eANP43ko
 nYjcNZU50ClBEw9Rm4NvQA7RyglgU62a2Fks5GGTyoGqb2CzGPyFRiOMeVKoiaLpKsp9sxLydFx
 IbzP8dft7nccj7Jf3PdJn2ceJi1O7l7QrBAAj62Zj
X-Gm-Gg: AZFdTZcK+qFn9m9ng721/h2YTTGDfyezZgMkY44mp3xkslmXLXEcSKXZVf8rCs/AZtU
 fgfjuhAtgrPv1zDBFxgGtQCRLrLDI2QFgyn5cs8lp7AXRBGal5K543t5i6/NqYjZO58ouhndcz3
 LWYIEjPl5utUFGo1GUQCSMcjjWeC9GAaUhDApNzqBXCNiDOTP8RtiwjCiXGajvRocqWb4MLEW0v
 u95OtBklHnhFTCATBc+HicHhGtGG36Sgtz6K6kWi2ZjzuyTiRJfTqWQmwxs4Dxgx6c468ofXoQN
 9yzxCNhBXEdZfT2ZjHcrM/evx/2Db/V5F5ksILVGald87eN5cFMkLdPUjFqnKRqq1xKXkP94vGZ
 8HSyaEeHw0EsnXg1zjR48rOm8d5QEngmm2QajReGXOXImkxaPh2rexOeM/9RKsnhZp5REK4+W+C
 oU9ISuxzvX4Q==
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id
 af79cd13be357-94f0f233d2emr1245832285a.5.1797621516792; Fri, 18 Dec 2026
 11:18:36 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:36 -0800
In-Reply-To: <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:36 -0800
X-Gm-Features: Aa3M54pL5CmyJ3ftbqe4IXxlUwhrBSNcubFdg9oDvKsmXNexorpSe8C71bka-mk
Message-ID: <CAC0gqY5okXQLfXYJwXT4KKxGvs61vsxZK94M2--UR_aEaWYayA@mail.gmail.com>
Subject: Re: [PATCH v8 36/42] drm/vkms: Introduce configfs for connector EDID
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

On Fri, Dec 18, 2026 at 19:28:25 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +CONFIGFS_ATTR(connector_, edid);

Using a standard `CONFIGFS_ATTR` for binary EDID hits three real issues in
`fs/configfs/file.c`:

1. `SIMPLE_ATTR_SIZE` is hardcoded to 4096 and `fill_write_buffer()` only
   reads up to `SIMPLE_ATTR_SIZE - 1` (4095 bytes). Writing a 4096-byte
   (32-block) EDID splits into 4095 + 1, so the second `store()` call
   overwrites the EDID with 1 garbage byte. Multi-chunk writes from shell
   pipes or buffered writers break the same way since `CONFIGFS_ATTR` has
   no offset parameter.
2. `configfs-vkms` states that writing zero bytes clears the EDID, which
   is impossible here: `vfs_write()` short-circuits 0-byte writes without
   calling `.write_iter()`, and `fill_write_buffer()` returns `-EFAULT` on
   `copied == 0`.
3. On 16K/64K page kernels (such as 16K arm64 Android), `connector_edid_show()`
   clamps `copy_len` to `PAGE_SIZE`, whereas `fill_read_buffer()` rejects
   `count > SIMPLE_ATTR_SIZE` (4096) with `WARN_ON_ONCE` and `-EIO`.

Using `CONFIGFS_BIN_ATTR(connector_, edid, NULL, 256 * EDID_LENGTH)` avoids
the 4095-byte cap, handles offsets cleanly across multi-block EDIDs, and
sidesteps `PAGE_SIZE > 4096` warnings. Also update `configfs-vkms` to match
how clearing works (e.g. via `edid_enabled=0`).

Note for Android Cuttlefish: our EDID tests currently write only to
`edid` without setting `edid_enabled=1`, so we will adapt userspace on our
side to set `edid_enabled=1` too.

Nit: commit message typos `edid_enable` (the attribute is `edid_enabled`)
and cites `PAGE_SIZE` instead of `SIMPLE_ATTR_SIZE - 1`.

Thanks,
Mark
