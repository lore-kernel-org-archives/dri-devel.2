Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BE7606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n7vHGEqd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF37310E77C;
	Fri, 18 Dec 2026 19:14:59 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EAF010E4E1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:14:53 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-94958650b09so211696185a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:14:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621292; cv=none;
 d=google.com; s=arc-20260327;
 b=WcIfNRYamOxE/K4AYDtNDjejb1b4cg8CXFm5DGtn1J43UTSEm0WYC8cMtx4+Ea+Eij
 AAtK2EZLLbDjyGHkMW94nV94ihZwBj+1k6Va4KRMcPCbnS3Hq9aQrcv1J8OCLSNH/fe+
 RJAA4tqLgdx8i/RDZqnG+Lzb8Lef3D1syxYq3Q6ibxi7X/GOEX65xWfFPqbnzfthS/nl
 mVZ2A8AqrLfb4GiI5u72qxHumhTKZdj22TIShac5gtq0OwKfbCotc2nl4CsC0lDOJTYl
 xhPmmzQfhHtEf1591lBJu1Xd//n8o8f3Y6qUm4G/JaOgoGizy2lE/H18Xj3sm4wbB0YJ
 sqIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
 fh=cuUs1ANlXhVo/3xue6Kzm9Zv6E63viHb9PUsBT6VwX0=;
 b=R56QAM9DUGYCcqg1Q/sA/0gyfrskUJLj/P5AJBWguJgHJhM2IqxyCfESiww5fok2Zq
 eGHN8C03Z/Keomz72aRgS7YbH2Lw5vdRTs5RTaGgZOUqWYg8qSIjYAHQWScmvh0ZOnMT
 +sMe5sJwq7+4I6D+WdPKiX6YioMaXY8k1kn0rixra4M/asoCDjuyMMqR7/q4qaGSD+tA
 hq5kk7SB6DGac/slyJHENoqKgTb2SdtULgm3VUHIJJhyzFVngVk7zbNAubQ+lLZ+adup
 d3yV1IaJeJ6lK8vtLsteYoJYnmggTZFyYMGUOKYEhwyHEWNprjP0QduC2/t13pP8rocH
 BbgA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621292; x=1798226092;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
 b=n7vHGEqd0hnL7Kotc6ED7wPw28gwcqYIEBRpR1zfPcbWh96xplKAdaMUTA6hcWw0RM
 PusXwQPxzf27ICi2SMjlfxcAtBFuULkXpYM6s8xBLeWSGiQiTQTVwfT9Yr2E7e05/lpD
 s8RaSVBvwiyTHk9i5WJsXI5MTmQLMQSvNdixFTh3ZhslPq+hFoIqSUliZk8wvGPvwrLm
 lXGNUqkL2afXhqVxoqUccyMzj4nU5nwx6plwM8WPwr5vHJE6AQ2WtoahPRzJ5p6e+OHG
 mkGLLxKaxlIMZLtS74QeSS+P5J+yaLnecKUz4VpKnLV3y46vvfwQXoDMO0sC5Z9/BagA
 6SXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621292; x=1798226092;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
 b=wSRNa+71qQq3wqhNnEXhIVzsdbc4qoChAUlExOarTK2HHtxT4G18nu67akAafUXnDd
 H9Fb/0h+q48BDXc46jCWqnM8/npP1x9jPEIumJGyoy6fXwuFFSBJ+R6h8ctDUbaunAbh
 SJgdxlFtk+nUr327oX6aAJfks87VM6pdPrHmdVGEuC9bzN974siNPfBly2EPee28gKi6
 ydswOOeOQcpxVe5fVAEqe2WoFjBiAHqI3OSq+WYFwbQJNsPoOl5gssSZwwa98zRcrC/g
 z2Cu9pWo3Poo8zURH3m5gqlz+a3NGUeqkd7u/L3oCFUNo6NOaWyGK/E7TsNdC4Z6JpnZ
 B0ZA==
X-Forwarded-Encrypted: i=1;
 AL+hErEwz56Dl53APxabjAy/BiVzCXDVbN2Wf4iN1ksF/hddozqYqy9Bkp5LglMTh/IyRx87iubIUUFrgh0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYOxNobI0UxA6lHVKlQK+3kpCDIO4RDanUsSdUzTApiULVxGed
 BelKftS9xl1BGpflLktHjlRL8Zb6nCe/uxkF6ZuHwtDDOxo0qGNHMOeQRZobIILQuH7yqsfA7Cm
 Geb3kP9NikV/kd2nv/Fo9Kzk4jfMx89j9Sd6qqNWC
X-Gm-Gg: AZFdTZevuvMi6M8GywVIcrWWSEGg8JoaDvbo7JCNEG790NpvrfmnHJ8CR+5Xk+cI3WD
 nhkZaYs7yf5EAwI2Zl+b69kfzeFid4QOxHWZ1TocbgofKK8ikxcbwf88Ob7SaJXlr09RP0jPbEW
 8FOOr8JnUDa462K8eq0YeYqMjnTvcJ5mr+NQyjFdIkl/JKEyrZYiKZLbGZGR+ozzJo/D9s49bLm
 tDEpCAsLAVYz/e49zb6ufZBZ95CaXA0FFF7kcisH9L2hlDifgCWUn6DnOYqGo9dcKv961H6Eki0
 0M0lviA25/jPV+zJzUE4iPPhvT0QqxoMnPLedYOR7np1IrNS4+YOxhxn76ZIWBKoRLhcSDCc8sw
 GSbe57K8XpjhuktXgwTyIX7o1MhrZq7yXsalIFNGc9z6UPujP9KA1u14VSHchQYk/PvernHBG4N
 rGw+lssdtwpQ==
X-Received: by 2002:a05:620a:6301:10b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-9504e683075mr421606485a.56.1797621291264; Fri, 18 Dec 2026
 11:14:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:14:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:14:50 -0800
X-Gm-Features: Aa3M54o8SBrE-1XLsoGxclATQJzinmpUUVjwluv6jgTK5uBgH3Qm_U6T_lXMi0I
Message-ID: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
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
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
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

On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> This iteration adds a series of configfs fixes. Two or three weeks of
> locking, RCU, mutex and refcounting work later, I am no longer sure the
> current approach is the simplest one and I am questioning my sanity.
>
> Can someone take a look and tell me if there could be an easier solution?

We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
we went through all 42 patches in detail. To answer your cover-letter
question directly: yes, I think there is a much simpler model that avoids
the RCU/kref/dev_lock tangle altogether.

Right now, the complexity comes from sharing a single mutable vkms_config
across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
the last userspace fd closes) and storing per-device pointers (->plane,
->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
Because DRM callbacks read the live config, config->lock ended up inside
mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
krefs, unlinked, and rcu_barrier().

If we instead snapshot on enable and push runtime updates one way:

1. Under one ConfigFS mutex, vkms_create() copies what the running device
   needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
   DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
   side points back into vkms_config, and temporary ->plane/->crtc/
   ->encoder pointers stay local to vkms_output_init().
2. Runtime-mutable attributes (status, edid, edid_enabled) update
   vkms_config under the ConfigFS mutex, then (if enabled) take
   dev->mode_config.mutex to copy the new value into vkms_connector, drop
   the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
   get_modes() already run under mode_config.mutex, so they need no extra
   locking.
3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
   (no vkms_config_connector kref).
4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
   config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
   live ConfigFS struct.

That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
is never reversed, and drops dev_lock, RCU lists, all three krefs,
unlinked, the encoder snapshot, and rcu_barrier().

For splitting the next revision, a 4-part split would make review much
faster:
  1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
     and zpos comparator overflow fix).
  2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
     12-13).
  3. Static plane and connector ConfigFS attributes (patches 15-36).
  4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
     note on patch 38 about dropping live encoder attach/detach).

Note that v8 changes a couple of ConfigFS behaviors we will also need to
adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
and requiring edid_enabled=1 before edid takes effect).

I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
11, 31) and left concrete comments on each remaining patch. One disclosure:
this review was done by static code inspection and checkpatch.pl without a
live kernel build or KUnit boot yet. Happy to test the split series on
Cuttlefish once the snapshot and colorspace/EDID fixes are in.

Thanks,
Mark
