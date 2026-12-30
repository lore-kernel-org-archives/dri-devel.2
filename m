Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3250A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixvOyjht
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E07410E65C;
	Wed, 30 Dec 2026 16:05:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FAE210E65C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:04:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B2386600E9;
 Wed, 30 Dec 2026 16:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B9D1F000DA;
 Wed, 30 Dec 2026 16:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798646695;
 bh=LA6RKwAt8c1Aje3iLzQRriCtW5YBn7ETmgwOM6sfhNI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ixvOyjhtqZB2MUlL5nTeOkkTPoSk5BU868KxFD4np7U9rpt/9V7sFch0s7L/d7OKD
 R1hDcz8TVb2+puqVCq3SQqjH/3a2tuV00MW3E9j3VKMpMYLLygvm1SlDkCAawDoih/
 4zpmQMKwobOSHl3dvybWL6FqFcBi0vP+OVSV30P+MBzAmx+XiI/mJo7FpOPg34BDay
 slYW2XZwtFEftf8ZGNsQ+SakIF3zTsLEu8sZ8Ofn/QsffS++vfm5AiUK8cPHVLJTve
 YRR2nzeEewjoRD7DoptKubXkDWUXd9Ii8Qdhtii629/hAnAeYNHMByi4huEkAQhGgY
 lca/fmjeu172A==
Message-ID: <sashiko-outbox-293038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] accel/habanalabs: Fix pointer wraparound in CQ and
 TS offset validation
To: "Li Sheng" <wirsbf@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230155530.2082714-1-wirsbf@gmail.com>
References: <20261230155530.2082714-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 16:04:54 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/habanalabs: missing Fixes trailer for eaa43a06b765
--

commit 429653806310981a393e050913bb7686aa7c4a95
Author: Li Sheng <wirsbf@gmail.com>

> accel/habanalabs: Fix pointer wraparound in CQ and TS offset validation
>
> validate_and_get_ts_record(), _hl_interrupt_ts_reg_ioctl(), and
> _hl_interrupt_wait_ioctl() add user-supplied 64-bit offsets (ts_offset
> and cq_offset) directly to kernel pointers before comparing against the
> end of the buffer. A large u64 offset wraps around the 64-bit address
> space and bypasses the bounds check, allowing out-of-bounds kernel memory
> reads and writes via DRM_IOCTL_HL_WAIT_CS. In addition,
> set_record_cq_info() silently truncates the u64 cq_offset to u32.
>
> Fix this by comparing the u64 offsets directly against the maximum
> element counts before any pointer arithmetic, widening
> set_record_cq_info() to take u64 cq_offset, and logging the record
> count instead of the raw kernel end pointer ts_cb_last.
>
> Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
> Fixes: d64a29af120e ("habanalabs: add validity check for cq counter offse=
t")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>

[Severity: Low]
This patch also fixes the u32 truncation of cq_offset in
set_record_cq_info(), which was introduced when that helper was factored
out rather than by the two cited commits.  Should this also include:

  Fixes: eaa43a06b765 ("accel/habanalabs: Allow single timestamp registrati=
on request at a time")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230155530.2082=
714-1-wirsbf@gmail.com?part=3D1
