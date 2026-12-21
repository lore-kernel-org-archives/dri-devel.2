Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EA5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVenvooc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51A0210E1F7;
	Mon, 21 Dec 2026 08:50:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5F5910E1F7;
 Mon, 21 Dec 2026 08:50:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7FE4841651;
 Mon, 21 Dec 2026 08:50:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CF61F000D9;
 Mon, 21 Dec 2026 08:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797843020;
 bh=/ZsDdfXqlt3h0K6cInJTrdAfIeO6iZTI81ZAYA2/En8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dVenvooc2Y2wafhDsaByvIwJReBwrP1HCyJ9lCyCJb1v8Zb+cKblqkJlAB1jvlCdt
 Bw/8XZscmrVlDZOdNtsZZk0/J0NA4Swa2h+y3CTkMCWLqjtNuSvfLsWUEfSnNmFM9H
 VzjxVoP16bSfqvPg91A1hknSXOk5mb50neEvFzpP7eCgKx/1o84GxkvE7Vthsoj2BU
 Hf4EtIODVIl1Vz8dFeyh49hFzA5fJpJqUQy5HcwFsa0gUIvzDB9WCQF64D/TcWNK55
 stnJRdN7mtKenEIkRdQdgHRWS5MftLiTXcawoee7NTtmjSjKTf3X4XUgNxBsCR0YBX
 nxTOownz89EXA==
Message-ID: <sashiko-outbox-281270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] drm/xe: a zero-size VRAM restore packet can lead to a
 NULL dereference
To: "James Widner" <jameswidner2@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <CANY+HFf9EZXKE-9+29MVnvyhNftzRQSdxi9o223jrNt2ty9BeA@mail.gmail.com>
References: <CANY+HFf9EZXKE-9+29MVnvyhNftzRQSdxi9o223jrNt2ty9BeA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:50:18 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe: missing mandatory Signed-off-by trailer in commit
  message
- [Low] drm/xe: missing Fixes trailer in bug-fix commit message
- [Low] drm/xe: missing Fixes trailer for VRAM migration NULL
  dereference fix
--

commit 16b6a5a02c5df764090568faf844645d6927faa2
Author: James Widner <jameswidner2@gmail.com>

> drm/xe: a zero-size VRAM restore packet can lead to a NULL dereference
>
> Hello,
>
> I found that pkt_init() accepts a migration data packet of size 0 without
> allocating a buffer object. A VRAM packet of size 0 written to the restore
> stream is therefore queued, and the restore worker dereferences NULL.
>
> The attached report explains the bug, the affected paths and versions, and
> what was tested: KUnit under UML on drm-xe-next, unfixed and fixed, plus
> test-only write-path cases on both. The attached diff is the proposed fix
> for review; it is not a DCO-signed formal patch.
>
> I would appreciate your assessment. Please retain reporter attribution to
> me in any resulting commit.
>
> This finding was researched and validated with substantial assistance from
> LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic, Claude
> Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission and take
> responsibility for it.
>
> Thanks,
> -JWW
>
> Attachments:
>   XE-ZERO-SIZE-VRAM-REPORT.pdf
>   PROPOSED-FIX.diff

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required by the
Developer Certificate of Origin before a commit can be merged into the
kernel.  It also needs a standalone commit message rather than a cover
note referencing external attachments.

[Severity: Low]
This looks like a bug fix for the NULL pointer dereference on zero-size
VRAM restore packets.  Should this include:

  Fixes: 49cf1b9b609f ("drm/xe/pf: Handle VRAM migration data as part of PF=
 control")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CANY+HFf9EZXKE-9+29=
MVnvyhNftzRQSdxi9o223jrNt2ty9BeA@mail.gmail.com?part=3D1
