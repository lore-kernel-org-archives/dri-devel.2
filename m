Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82689606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lb8Lk9r9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E308710E084;
	Wed, 16 Dec 2026 09:45:59 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C61510E084
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:45:53 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce1b8d16c31so920577a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414353; x=1798019153; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eErtUzgmGBAM4cIRwoJZfOR4NgKUapemRiI/e5S4tWk=;
 b=lb8Lk9r9FtKSZnq2le4TZG0PvvOiyQR9jI/ic2CGaS9lnfzdBlBE1d05cy9XrI2G8k
 o99z87vX/024IaGC8XRRQihzk/pJJoRzuPodJhBrM6C4p3JTXHIKmJ0EB7DfnjNEtbtN
 TZoMJ/HiHcxWWijFHJdBxXvTouIDinYI5IpgilAJ1SOpLP9Coy/w/yk2YnNddwR8oS6L
 rlVoRoRa3ccFr/WIzzaDGWB05T4TWB/iqcW6TM6t7Zr6MjW3FOLOAC71POSU8yNa50hl
 YVr8Q1APxSXpKOGLp7Rx8W5cJJgDMzibRAlzlAXGakUNsdPwlG5cCR49oa3I6/LdH2Hp
 tw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414353; x=1798019153;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eErtUzgmGBAM4cIRwoJZfOR4NgKUapemRiI/e5S4tWk=;
 b=k3eHsjOympE8ZRiHJVKv1aUZihaVdUuZ1K70ktwPXRhIlj44B+cG71/FSbDMoISZaO
 bUpKLEmIP4CbJlUoUegw9edAMOXVRmZ7Z5qZh0wzrMzG9VbHNB6dsCghs24D8cVRFFaI
 fwZu6sdqi37AZBVRqdJmFFLBDmVdPm51Y+7VWRdfi4s1C401bAG1TgWR6PvXI0CSEjII
 QGFK2EMjxPpldWyjQqMu3R+GMtQMCajrCXsrhJ9v2ToQgCUr+FoOz4iZJTSvnEa7qp4R
 Cr0Xm8+0qo5FEYskZSiyJhdZeH7n3Yfuaw3bK86BHgdMEG+x4dzeHeuuBfDyTDk9h1bF
 CjWw==
X-Gm-Message-State: AB4q+uHi+5fwFKqEqABda9jVixbPWAhY3R7eWXgKT5r2AB612hH8NYLt
 UuStM9rUXOh0TlDQFixhm1wjX9KTPpFBcjLbwpt7rHugVA3OnkhYePVn
X-Gm-Gg: AZFdTZfaJsaG+3YtgOxYmy9f2zGfjjgWBgewe5+BMaOi/h81pNKLTn+o0dFqLO+Ziat
 sfiznbDW9qnSeGTQytoLK7MQo8LhfIUwuKFG7n5J0Cz8ycLgCsSFpTBlBPRdmmOwQTiouOl7cVr
 o8W7iW2LwOK9aeX5I91hd7p39enjMen1h1F/tiTgpn6DKCn+4SEicSj3+Yj8FCV9G1+acuo0cm0
 qwKTmHlf3+Htr7Dwv7JOWyU8hqnmmqZqLb0pTohB4ZI22b5LeabRemmtpje5QM6LCgfB6zppOv7
 pb1H5Dhxi+3Y8LrrVhWvU6O+agpSI21C9TScJUvOMRcjjppEttS4E1CAq/Brq98YiOA9Bk8I8MY
 hJHHS2no2XJI4OjzD/PhY/8W291HJgmUvHsdFVtm9Hm7kmvO9o9Ta7riTUu84SqBkWRzkbekvhb
 /55F/TcVVtmXhNvovnPCYUAzzX3EoCgh6MhS5WbQmw3fLzehopXSAaGwflQClTfmF1Fvvci0AGX
 XK7AiMiupvJFfBaFPJiDWhF74asy629rtq9y9Zn8lo3WJAjl/EJlcAc4rVOq37Rw+7ZRMrv2+c5
 0yHWG0dhbNIgp3nwHnY1KVuZKBC9u0BGFbeX0cCIFGBJ/+kyB175uQ8vgV5UWPN1y4tI70JxjQ=
 =
X-Received: by 2002:a17:90b:2d84:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b945ee534amr1727573a91.16.1797414352865; 
 Wed, 16 Dec 2026 01:45:52 -0800 (PST)
Received: from 192.168.0.7 ([2001:e68:5474:d9a1:91d2:8a13:82d4:5f7])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351ed91esm8914751a91.7.2026.12.16.01.45.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 01:45:52 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 Steven Price <steven.price@arm.com>, Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dracen W <dracen1111@gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/panfrost: add SUBMIT2 ioctl with timeline
 syncobj support
Date: Wed, 16 Dec 2026 17:44:54 +0800
Message-ID: <20261216094454.88565-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216095948.2df4d8e0@fedora-25.home>
References: <20261216052702.79263-1-dracen1111@gmail.com>
 <20261216095948.2df4d8e0@fedora-25.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Boris, Adrián,

Thanks for the quick response and the detailed context on the panfrost 2.0
roadmap.

That makes complete sense -- introducing an intermediate SUBMIT2 ioctl
that would later be superseded by a panfrost 2.0 / VM_BIND submit ioctl
is not worth the permanent UAPI maintenance burden. I will drop this
standalone RFC and close the companion Mesa Draft MR (!47491).

I'm definitely interested in following the panfrost 2.0 work and taking a
look at the panfrost-vmbind-heaps branch. I'm still fairly new to kernel
development, so realistically I think I can be most useful at first by
testing it on real Mali-G52 / Bifrost v7 hardware (I already have kernel
and panvk builds plus a test setup for it), and picking up smaller pieces
from there if that turns out to be helpful. It looks like the
gitlab.collabora.com link currently prompts for a login, though -- Adrián,
if there happens to be a public mirror (e.g. on gitlab.freedesktop.org),
or if it's convenient to share it publicly at some point, I'd love to
check it out.

One side note from Sashiko's review of this RFC [1]: since this RFC
modeled its sync_op handling closely after drm/panthor, Sashiko's
findings on unbounded sync_op_count prompted me to double-check the
original pattern in drm-misc-next, and the same unbounded user-array
allocations and loops appear to be present upstream (which may also be
worth keeping in mind for panfrost 2.0 and the shared panthor/panfrost
helpers):

- drm/panthor: panthor_get_uobj_array() allocates with unbounded in->count
  and bare GFP_KERNEL (no __GFP_NOWARN / __GFP_ACCOUNT or upper bound,
  which can hit the INT_MAX WARN_ON_ONCE in __kvmalloc_node_noprof() or
  allocate unaccounted memory), and an unbounded sync_op count also leads
  to O(N^2) linear walks in panthor_submit_ctx_search_sync_signal() and
  unyielding drm_syncobj_add_point() loops in
  panthor_submit_ctx_push_fences().
- drm/panfrost: panfrost_copy_in_sync() assigns __u32 in_sync_count to a
  signed int and passes it to unbounded kvmalloc_objs(), and
  panfrost_ioctl_sync_bo() similarly passes unbounded op_count to
  kvmalloc_objs().

For the panfrost ones, I'd be happy to send small standalone fixes,
since I can test those on Bifrost. For panthor I don't have CSF hardware
to test on, so I'd leave that to you unless you'd like me to try. Or, if
you'd rather address these array/sync_op bounds as part of the panfrost
2.0 and shared-helper work, that's fine as well -- just let me know which
you prefer.

Best regards,
Dracen

[1] https://lore.kernel.org/all/sashiko-outbox-272187@kernel.org/
