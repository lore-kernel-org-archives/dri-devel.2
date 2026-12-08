Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9B9606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKXB7qnc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FA4610E12E;
	Tue,  8 Dec 2026 19:21:36 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EC3F10FCBB
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:18:25 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5bfbc67991cso754851e87.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746703; cv=none;
 d=google.com; s=arc-20260327;
 b=ObhMJKhGtO4Rl/gX7CLOlEm+VfkFv2Gu7Z/yXt5lbOu0ttdutpVe8mcPT1KD1KXHBA
 S5yRs7LP2YGbiWsMZZUGolpXo8/fAs3oj79bOuNCXIK6PyaNRnHfN96Tcamm96z1NChv
 MVBRgnn7mF4DnocaptG0GZkP41u9iFqnH9OiixbiLHHLxC17CIIrf5mw4MtFB4GXqa9v
 FMUogcOKRf0rPvK1XEicYmJVN13g446xJCvjVMpiyeC8I2mPZlIGpXL5MueC/t+5lRvh
 TgJbX0idXCTSZaFaji0xFwnCD0bByz3lp8sR2gRw53sOYtEox/E6ttIN1jnXMaH3196E
 LLXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=x/hERlwZKIGlfctZGLx7Up7zHcOYiopyO8IZ8WPLRRg=;
 fh=Iz5XZK7QQ/o1r89pytkSy317EKfLlctRPR7hxyEJG7k=;
 b=HI4vo9TtkamU4KMipUaNGLnhWXbq3VTeSGhS4Ir7ffoiNA/1lCslcuzpufyAk4zDSE
 AYkR9gHmemzccISsrXynBLcOlZz3voP0W+82PIb0dxJm7F8JiN7Osd8yzA/4aataQjdB
 ZjkF1PP88GymjEW/FPtoXq9hK3FNtsW4wUxyvXAeG8RBkp6jt4Pusi0dCD5jNcoR+Mrm
 4fsdiC2ccU/5baIy/JUHJaDBFdizmXBy6R93eVBBB9fGFjMrjgmDD683hTxxXiDxVqSy
 drCCKK6fTRKXeQol60jAouh008i0QfwZeL9D4lCkVWxfNvG3xi4W8E8Pl//563A6pKCy
 zjRQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796746703; x=1797351503; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=x/hERlwZKIGlfctZGLx7Up7zHcOYiopyO8IZ8WPLRRg=;
 b=HKXB7qnckmlshO8EjbCFU52Mj8n9vT0jRG6+xCfR2ZSbG7N2WJS83ehxA9CWD9ACh6
 KNo646PowMRoDr3VJu6GDUCeNN/zZZ+tIUditE+FlS0un7wI7DwlbNvyhuqPdEMRaPe1
 fnrhozuyjME6HhQLUGfue3sgbwBIk6DC01QpJlaxXFtrVWDkGzAGhbUw89iBl3azAZ40
 SI00u0JFUgV6ul8/sRWeJ8UxTjR6rLxmZwWJNnnhIrx+iopl9oUOqUPrr4xNQUeGGvpW
 zmNDBiw5YmWzMyT1jKYkbYGjWpeKqkdTf90/69cQaOTw8cNQuQf0IHaIuTFXmPfZHhg8
 hruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746703; x=1797351503;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=x/hERlwZKIGlfctZGLx7Up7zHcOYiopyO8IZ8WPLRRg=;
 b=Woxj9YZP1SDpWSEpU1wSttD5igKbGt+vhvVrCJUerYedPDvL6Bn3dqf3byToUSb1Br
 SB+M3OTKSSFaN/86AT5xPXpDjRUQiTtx4XtGbkqLlQzBCOTbyMly//678OBArPCnxSko
 8lKLpFMx3Wvf3b9tn1BJZBrhhHQ988b4Rcq2tmI9kriS0jZPfja9zzNyI973qz6xV66T
 9nXC7bzNPewKaN5OmgaXVfbgx5voyPI5Nuf4wa/pPEU+1dn4GodAhj6r+xFvq7/1C0Lp
 uOgakk8sDfcVu9JdStpJIGN6+ARWnITYSdcraTMIt7KwiJgNR6HjQjuc7jfGn636xMm9
 99CA==
X-Forwarded-Encrypted: i=1;
 AL+hErGsfockBEk8/J2tAoGn+cpTCENlYHOPYIJALUJbQJrEZIzRTjotixGGo5dkkFgluN7aTbnWyD7ZUcI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVK5bl7XpFsc7dXb1kjoBJZtr2p99G08AmdlNyUatmmWmqccuf
 horK4Sldery6Itq8bw8viiQREsbIUI9M81WS7X0vPssN89qN7XrIJ9R0Ycht+gsKCxMqxNBKKaM
 wCFIlb1TlDpnj4PzruAcCR/7GXWP1JEs=
X-Gm-Gg: AZFdTZeYyxR6LDEHYfviRRDyhyaWqCnqgkS6ptIj+Nyu+9gC4hQ4zu1OG7240moAML/
 Ec6SlyQNed824yB9w/KGFhoD9YcKXfTs1Esg1BGCUbwQnfrw1kCYugbgxr5B+8LtSMmx/lrhyOs
 TH4JO2JRxY3pb5Ft/z/bRwYiseBcVOrrMqEXNud9msPkXke6m09vL+3HRj2msQEFAny7lDr/ewd
 VHgTqYkjFz98ITAPRlpFNBS9Wqd/9AMiisjaJ44Q+ecTGx/mYdkPv4uaGt8WwteCElHiz+hsVqj
 gDXLEBz3Bvl6xnoZkcWP8ODsam4rbgdX3kxFJo/rlBVIToR/aMDWtNxWMiI2UmdA0Xykq/fuycP
 hhvwCd+nytXioy1rfJh5ze+h4get6Xes0FLWpn9ydWoXdMj53yMdykPCDyTrTbavn0deVBuUyH/
 ENIqh5NQBMd2Ql7PVpfh5wojHUu5eTBxxV7IJIM5hZktZrHsYS1BRNhMKOcLxswJg11iCWyQctV
 vMvQ3m+ZH22xiiaThSw6j2/TubgeJJs1DVozQ==
X-Received: by 2002:a05:6512:3047:b0:5bf:b90a:62de with SMTP id
 2adb3069b0e04-5c385f41d1amr3380956e87.5.1796746701673; Tue, 08 Dec 2026
 08:18:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jesus Gonzalez <jesusglezasenjo@gmail.com>
Date: Tue, 8 Dec 2026 17:17:45 +0100
X-Gm-Features: Aa3M54rXPFhiOjSJPc0pws5q0HS4QtJrrSZZOnsrVKeKJmUxXi0X8SAoIokQhY4
Message-ID: <CANvK7tD1_LCtbT0UETa=nbKokSKPj+eDouwpq3=-pRtcTXoMZA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/1] drm/xe: keep VM-bound WC BOs resident during
 reclaim
To: Matthew Brost <matthew.brost@intel.com>
Cc: Neil Zhong <neil.zhong@ugreen.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 08 Dec 2026 19:21:35 +0000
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

Hi Matt,

This is another reproducer of the problem in this thread, on a
different platform (Lunar Lake, 32 GiB, Wayland/niri, no video
playback). Full logs are attached to
https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9943.

Machine: Lenovo Yoga Slim 7 14ILL10, LNL Arc 130V/140V (8086:64a0),
32 GiB, 8 GiB zram swap, vm.swappiness=3D10. Fedora 45 kernel
7.3.8-300.fc45, niri 26.04, Firefox 161.0, Mesa 26.2.8.

Reproducer (fresh boot, idle desktop, Firefox open):

1. drop_caches, then dd ~28 GiB of files until MemFree < 1.5 GiB.
2. Run an anonymous memory hog (every page touched) until
   MemAvailable is about 2.7 GiB; keep it alive.
3. Run "btrfs filesystem du -s /.snapshots/*/snapshot" (28 snapshots,
   about 110 s).
4. Stop the hog.

Steps 1 and 3 alone do not reproduce it. 3 of 3 runs on stock.

A/B, 3 runs each, stock ttm vs ttm_backup_bytes_avail() returning 0.
Swap-out (~1.9-2.1M pages) and kswapd scan (~8.7-9.6M) are the same
in both sets.

                              stock             no backup
  kswapd xe_bo_move           796/708/1067      0/0/0
  stalls >=3D 100 ms            5/6/6 (17)        1/0/1 (2)

The 2 remaining stalls are the Quickshell bar re-reading its text
pages from disk, not GPU related. With stock, niri waited 240 ms in
drm_exec_lock_contended and a Firefox render thread 165 ms in
drm_exec_lock_obj.

kswapd is woken at order 9 from ttm_pool_alloc_page() by the render
threads themselves (QSGRenderThread, Firefox Renderer), with only 1-67
free order-9 blocks in the Normal zone and ~20 GiB available. This
matches your fragmentation-driven reclaim analysis.

I am willing to test the priority series and the fragmentation series
(or drm-tip) on this machine.

Jes=C3=BAs
