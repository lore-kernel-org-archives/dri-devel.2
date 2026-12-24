Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3D9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=jCfCWBFD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FA9A10EA26;
	Thu, 24 Dec 2026 03:30:54 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E9F410EAD6
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 03:30:48 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-38af265f23cso4878209eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 19:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083047; cv=none;
 d=google.com; s=arc-20260327;
 b=ljBieZTs6iso0U+Jb18Kvh9rbKOsVaPMDHUGrupCa45JLYb0pG1AKBn00qHZTzEXWO
 mSsoNsFhhhHkZtO1fYihnwzanzIATV9RieDbox/Rfrll1WsQExkua4BxdKmgYGfcg3Cy
 dxsirGoDXm7gZywyjzAvS+vt70qpaEnYVlBi98lcJw6RrQDT+Ny1dZDmxioG7gzx4fdo
 CiiKL+FytP0OdnvPTy8WEeBtgipwKpbimHKIDFPBOKS9HSGBysMEdxDhGZbJ3Pv5QLNu
 XAkUiw107EAu73Y3MhMMYWnpjUPPvEFNkGP6Quv16B6QrGTBKnO876y8Fd6PYooZjmt0
 lnZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
 fh=d5RF5BiEhqJeGZ0iciaUT5q4WjKIjpDgvM++Hu9W8lY=;
 b=WcvCUcB1uQUi4paOQ2FwfYMjYth1pT19Vri7c5If4dCUqrEPd2S/eiqZcrmlSZqh/J
 aqnAkOl7FWiX+ESKThh0BSId3PwS2saQZNlXc/qyPvKoBZXZKdoOeHKAB43LHYKirHjv
 NPdHMhdNfpO2XrxoS8iJceNhxDkhN9u6wlrTYDre+UUpI2aSPLW+LXN7p2QmgPpKJIgZ
 pBaUMS4Zeb6VWdvp5Cfx1RuHraLtxhGUaE3iwVv44hFkt3eRHEopIWs/sOmVrrbO353i
 A6on9k+mma95qsnXoOuVsw6EUs8CWEZG9IYfOlIcG3Z/q3KPLhk57ki1rlb5NSScfz3l
 J2ZA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=0x0f.com; s=google; t=1798083047; x=1798687847; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
 b=jCfCWBFDKGbj8xWyyXwlAYiJgEJUHUhjPnohXi7Fjq1qAn+1rvk/a83G1P4dWKOOEI
 fdd4PmrOgVJMQRZeG6IDjrYw4a/Un9UebsTEoP1SU1PjBKlZRdLHLBB9bLOwVcUTubwJ
 BiHrSCe2+ksanuwPqulzS8gyEEXSykZ/K+FgY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798083047; x=1798687847;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
 b=BzKnxeydNlZAsNc/0mD05OfRAjmFT0T3kK8Oub91kr3RJUzWStvqfXnP6Dqf5UJkuB
 fisr8Wmqg1d3nDVX/fNMqKJESdwCueV5fPIMrmHBUOmapxuI77CS02M1BPruSMDUEZr9
 PborSGwdXr2dNfluPABl6/iuRzQvsJttWOJxZ+EW9chg7bCX557Go3pezXuZKQ+Iiq8O
 vFDb0b3TJkpkmALFw7+8CQR3u2dbGy5ObY7ArABS/EeG2GCkZQPGiIjeyzhqM4muFnC+
 nDDtcFGLxCkXqzjLqpJQ61yHkDbvK/ZwUThr8ASbMuQ541v3qediEVtVm2ofUHDJjlhA
 fHpw==
X-Forwarded-Encrypted: i=1;
 AL+hErHr1276jpB905mX08nv8FIohJ2pUZ40NDhhQxqaiod757fWZfT2PSju/xLqnnBS+swnl99YjGuFijQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEKtReaBuAQh9fuZmQ1DpPporSSHKohSNp8vm5QZlgYZe4vKJ6R
 r1k0Sj+qh6j5XTRDygS47hDoS5/X9AsTDvUOw++Rp+mtz7hCpM6a++WiVxLojkK0b6VngMfDKQb
 L1xOhufj/YbVlB+3r0+cMJ6XifwKepUZLhw/zYmjA2A==
X-Gm-Gg: AZFdTZf1YOe0NJgCUHum7q9PHV9kR53evKvRfvOPj/faU2b7JxtcVcv9gfBcZDvSbko
 cpWcUTh7YfW1UmSJsthyCd/ntwd6/DhcSfofCDihjv/7Y9OIHSVHFQo5SGM1dTn0CH7/WSzvlYl
 c+Rn+EKWZ2tA3u8dvM4EaGzc4nYV8V7apXT0qBKALFZ5ApQ4BvrhfOWQmUsCPxVmrCHUaLrld/Q
 e20X6G1YqndDOR57h6baBh9w30Hhq/fDISePfa5Q0FyepJzpe72hZyCYa4posLe2UTDSssw229g
 K8ZYWBXRR2jIySzah84O76FYyeT1wD/l6ipa5brFn9HQF9dnBG3DrV9jeEBQLJXEZsff02ILSrD
 e2ap4VmAAMysr7yuwrTRUEjBSyeGXNL+8a1LwaaEfAB5FHwwggeN4x9Vhr0PdG5Vrja898iDwIm
 sYKW5z0vTAjj6RQdhf
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr6520170c88.31.1798083047310; Wed, 23 Dec 2026
 19:30:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
 <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 12:30:35 +0900
X-Gm-Features: Aa3M54pBgEO485XkjA4z_MutQntoz9e29DPvmaKoWLvsUb2tsz8rnfNhg6TV9aE
Message-ID: <CAFr9PXnxzeXJLY1BeN6YNJSiueYm0_gbJ_CbwJ8cyGWj0maaJg@mail.gmail.com>
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, 
 Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> Seen on an RV730 in an HP C8000 (parisc), loaded with radeon.agpmode=-1
> so that writeback is enabled, where debugfs radeon_ring_gfx showed
> "rptr: 0x60000000". PCIe cards on big-endian hosts hit this by default.

I tested this on my Amiga 4000 with HD2400 (rv610). The bug doesn't
cause any issues right now running some test programs like an
accelerated GLQuake build but that's probably because the CPU isn't
fast enough to push the GPU hard enough. I confirmed rptr is wrong in
debugfs though.

There seems to be an issue with new sparse warnings but as far as "the
patch seems to work and doesn't regress another BE machine":

Tested-by: Daniel Palmer <daniel@thingy.jp> # rv610 on m68k
