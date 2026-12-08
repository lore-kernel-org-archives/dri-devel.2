Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBFB606B476
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYC/oPsB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7028010E0A6;
	Tue,  8 Dec 2026 07:24:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A60DE10E0A6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:24:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 74A39414A4;
 Tue,  8 Dec 2026 07:24:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469391F0092B;
 Tue,  8 Dec 2026 07:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796714657;
 bh=fE0ZikLUzr31ZjixNoMQGd1macSdoYPHYn/mCyx54E8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SYC/oPsBekB2OP8tEafYOKRf2IsZ6aKdTtQU3VwdjQdeBgOjSoOAcBX78VaUUq878
 8HzlW3y/O/ijAosVcxgOm2+IsGZRXE33A5nO04D+cMPWjW8MzQAWsTlNlgKgKKJysx
 VJFV/hAhbB5+baw/1zl/xJQnryfNkP1kzXbW0L2KUa/wxHfPCJsyulIyQ2+bG5oj8U
 ipWZ4jJytzs+lzn8FxpSD19tjL5YhwHrgnutKCY7MuUYKMPeePw2ruo7XHYc8HWtVR
 tJK7Juth5OTdseqQadacLbdkoBZdrhLx3Bw73d+D7QiG81kBjRJydJz4LWBh09M4nt
 6xT7v23roKkxQ==
Message-ID: <sashiko-outbox-255919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/imagination: Read complete input struct for
 runtime info query
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-dev_query_ioctl_fix-v2-1-7a878323c189@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
 <20261208-dev_query_ioctl_fix-v2-1-7a878323c189@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 07:24:15 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: commit message names runtime_info instead of
  gpu_info
--

commit 6027e821a0afc38dbc8fdb27f333cae37a0673a2
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

> drm/imagination: Read complete input struct for runtime info query
>
> Read complete drm_pvr_dev_query_runtime_info input struct for
> drm_pvr_dev_query IOCTL dev_query to allow validation of padding field.
>
> Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")
> Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>

[Severity: Low]
Should the subject and commit message refer to the GPU info query and
struct drm_pvr_dev_query_gpu_info instead of runtime info?

The diff updates PVR_UOBJ_MIN_SIZE() for struct drm_pvr_dev_query_gpu_info
from num_phantoms to _padding_c.  struct drm_pvr_dev_query_runtime_info is
untouched and has no padding field, whereas struct drm_pvr_dev_query_gpu_in=
fo
ends with _padding_c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dev_query_=
ioctl_fix-v2-0-7a878323c189@imgtec.com?part=3D1
