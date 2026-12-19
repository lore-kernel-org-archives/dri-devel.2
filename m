Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96132606A334
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1q6yjwR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04FF110E672;
	Sat, 19 Dec 2026 13:51:38 +0000 (UTC)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com
 [74.125.224.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5ABE10E672
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:51:31 +0000 (UTC)
Received: by mail-yx1-f43.google.com with SMTP id
 956f58d0204a3-67da69e7c31so2743376d50.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797688291; cv=none;
 d=google.com; s=arc-20260327;
 b=ZYX/6JYwSrBsH9kAkeN8zf3ZfWt9pZ1ObQdMbNwNRo7c5+ySpeNxBEO0IJt8eQ4CFr
 cuCMA4UuZc6D21daGLsaJmEoKVIj4JSIumG3t+39LjEO/l2K6WpeWLKqJ6z2zbQO3/RB
 MkGVxW4VcDoPKVNYOXLADlxZDZkNwQzymzhMJ5z/wokTxFbdMEovSk1EIzuCdLPSvifZ
 yDxF2FAAYC35vaAbi1bgbSrKDvcI1w714LejcF9O64tw/LRTsv7Yumqmktsa+/vKDVII
 y7LopIsyMokFrGK/tnpmCL3XZJve9voTpg359iVoNaLNUmRNfO1GeXeZBhXLOKJ45dfx
 7TYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
 fh=tghMAkWjTd1S6gSntYj9rg6mZ91DpZ78zlYfuaphsZQ=;
 b=nK6jq8p88HZyhdxeiqzyVReEHm6MpFhCHPPHg8R7+Yv9Tm9XbJkA8681OklvHd8yXp
 sOQV9Y9FsUSW5fYjvnSQ1OZSzEQgMWimV644s0wdh0PfNTbZxFFXRvzmVpZtts8d2+tk
 FAmnI2heBs/QOgEoI//K/bxshV7tKNS1/gvhcowkAa2KCv6ofRKWoC2btv4nXqFWrdB6
 SU+GXWGTWNX0UZjApZwJDsw01k0jbIsPA1w+r87P2Q1JoR1JIhY67TlvwELMtrVbpgwy
 lrwxyW/xopQsaPI95P8XTd7D8XIb2KSvF6iPxEm7LSb2uE/rfj96+L9nLGLx+bzEBzls
 lgYw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797688291; x=1798293091; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
 b=L1q6yjwRl5/AiakO79SJn7DxR6OKnUtQyB9xuTQsWu+BU9Y3qL94zwv4DRTvRXc6Mg
 fmjDuB4ckOOTQ5XXOVwctklQLPwbVP1KRu3ZE6MV7inzgcKkVjMiLnCSoXie27O7RA6o
 J5xAP/+U+ME0r8AwOijHnzRekGXv+hhv3VDsMFl/L1UKubePw2Eb+WznSfwalWnmGg0F
 3Yyig7TtZC2xM14mQXm5xzjQzwhK6t/3yEJloVQMaDfRK9EIN3O1Ggaa94jvE3ozPJ6p
 omIgw0FfY9+oVHnua6CrVMSssd+HbPAZBez2j+XEFrDm7PF5hkxKwe50M+vxh1YxvHaI
 sL8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688291; x=1798293091;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
 b=kbii7wWniLaHglH4B31yf9o3brEJqzOhp7rRFRHo20oY5MmX82YeQixGcOh6yj8iDv
 0zu4i4ZFIUVQ7i46b1QaKhGUAFUy1zvhkrewmmK5MzBWfRfnbtD68TBSnSl0syylmVqW
 8uSK/0lSRXPiFyMr0oYew8QxFGevRiNBENo3pKXbmUNQ/6g1aaV+OP1ojMAeQ/y0EKCZ
 +GvBdahu45zVRKRZGRpjI8KKymVxIW0UAbNVrw02YzEmK+lP29/qt/msLxRLvdG0LmIY
 ImHx/XdI70pO/x03EHNM5B/OoY7ds4NAByVcgyLcjpqZw5Vs+EmewGt23Wn5RjeNKuwH
 mGQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH+F+NB04ho4GqQtMENlRwi5qcWaZO0Atefmmzy5T/vl12g724INHz09EM9dWeGAjiH7gyCgwLkyac=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkf2+QOFK2/NiwzPSwAtDqyLxBrMSJKxaKFECj+RKT7gAkTCA/
 8JorysfmWhge9Q3a/pwuyVlfTJVMsD0OzdKRHMEVD2ckGuytyXRusEKSM+K+yUR/ufgRCH3CYU1
 jEuSGmXLX4Hbm5xYLH4cjKMDeNPlyuWM=
X-Gm-Gg: AZFdTZfjL18CZrXxs4Ko0SCcqLX0+afbUAXZ6qmUmBU0b6xd5+Cf2Ga3+YqRjlkK6OM
 Dymg1f4Eslc+HK0DIwJRNGzR5cTtn+5edVzZ88Dsx95OXhfpu3neay/eL56ifgwGeNG2QY9B9Dj
 K58/rL4AAuybb7MAJd1q/fCA8Bl3kPmdUSA00FtH3flxYscdoK9bILRnICksCMsovpUFJdbnmug
 LQe/P2BJCmx5/ZqkyEt1BIsuc7Vre3siMSbiY/iN/54fvRK0aXWnzGQrm4y1+hbloReV1i6mMpA
 BJ9J3NuXhniJsqoejh9K0ULc8iwR1FGupImHfv49hufikxtWUEoNWZp3zyblB54AykN1f82+j9M
 vfS6XBM/tw2hVF7uSF9VoY8Rxgt3IuOxHcDOhmlCjm2CI2einCe0H0gw3fRik
X-Received: by 2002:a05:690e:b8e:b0:67c:cab:bd76 with SMTP id
 956f58d0204a3-681da8faa27mr578696d50.72.1797688290328; Sat, 19 Dec 2026
 05:51:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 22:51:19 +0900
X-Gm-Features: Aa3M54piMkOV2HzCUOwsNBC-ifYuXnpXIVbFMaUjTsgzjyL5u4XHpB2paSq4OwY
Message-ID: <CAKbEznu0o=ffG_0x=_zaf4LJpwHkSqoEzgJDcsU93fmTG2-yZQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Jiwoo Kim <arpe1618@gmail.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series stands on its own: it does not depend on the asynchronous
VM_BIND series that will follow, and can be reviewed and merged
independently.

- The four map/unmap paths each order allocation, application and
  release in their own way, and the bugs this series fixes (three UAFs,
  the pvr_vm_unmap_all() hang, and others) all come from those
  differences.
- Patches 1-6 fix these bugs, and patch 7 routes every path through a
  single create -> apply -> fini sequence, so that the same kind of bug
  cannot come back.

The issues Sashiko reported all need only local changes and should not
affect the structure. So rather than sending v2 right away, I would
like to hear your thoughts first. Any feedback on the structure or the
direction is very welcome.

-- 
Thanks,
Gyeyoung
