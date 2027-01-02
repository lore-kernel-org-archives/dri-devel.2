Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD54B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGJVJ18s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0982910ECDA;
	Sat,  2 Jan 2027 10:59:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC0FB10ECDA
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:59:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAFD4605FC;
 Sat,  2 Jan 2027 10:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE761F000CA;
 Sat,  2 Jan 2027 10:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798887562;
 bh=6B/UNlUywwKgqY3eR0SlCLdaap9izov7OXNeEzFstJo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SGJVJ18s9+i5zDR03w6NfHgaPW1L2sZa7+DvXNP7vDvhnSZFrU+RbrmLNGiRWeLVJ
 y/GJ5qSlZruB3Eulei+A+PzjgAFTTQ1EaklsrYuAytu71NwTihmko+YeyWvTOt5VCD
 x8CMXUk5GWCTysadU6oRKzVWJsTerDpcnguclrXpy5kDUiWLIVJrnGs1B8YfJjnc4A
 HdiNT+/Yw03sP5T8izyZuvc+naRmtw8oU/uvv3BHVpNxkckOk5M2uyNwReFkb/uWtI
 svbrU5NPuqlQDBWAHIiNGWfGPJvd62hNRYcqwi29COts1KQ6zQj1miAqUb/r7W0dqT
 SNDRVTvvLnxEQ==
Message-ID: <sashiko-outbox-295340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] accel/ethosu: limit the number of jobs per submit ioctl
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <dfff31ded29641f19fb18a01c81d111d.v3.15515732093@163.com>
References: <dfff31ded29641f19fb18a01c81d111d.v3.15515732093@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:59:22 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] accel/ethosu: missing Signed-off-by trailer and corrupted
  commit message
- [Low] accel/ethosu: missing Fixes trailer referencing commit
  5a5e9c0228e6
--

commit 93b24a80cf78fe7083697cc1d12862b8c2b92d4a
Author: Hao Liu <15515732093@163.com>

> accel/ethosu: limit the number of jobs per submit ioctl
>
> v3: Narrow the per-ioctl cap from 1M to 4096 after review, reducing
>     the maximum copied array from 40 MiB to 160 KiB. Drop the unproven
>     allocator WARN claim and frame the cap as a per-ioctl resource budget.
> v2: Split from the original series and resend with fixed mail formatting
>     (v1 was corrupted by quoted-printable encoding).
>
>  drivers/accel/ethosu/ethosu_job.c | 6 ++++++
>  1 file changed, 6 insertions(+)

[Severity: High]
This commit is missing a Signed-off-by trailer.

In addition, the commit message body contains only the v3/v2 revision notes
and a diffstat rather than a description of the change; those belong below
the --- separator so git am strips them when applying the patch.

[Severity: Low]
This fixes an unbounded userspace args->job_count in ethosu_ioctl_submit(),
which was introduced in 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver").
Should this include:

  Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/dfff31ded29641f19fb=
18a01c81d111d.v3.15515732093@163.com?part=3D1
