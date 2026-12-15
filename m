Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F4A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icUYOgnj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBC2010FF2F;
	Tue, 15 Dec 2026 13:40:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DB4210FF2F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:40:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EC1DF43714;
 Tue, 15 Dec 2026 13:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5841F00936;
 Tue, 15 Dec 2026 13:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342009;
 bh=H0ac1E/CoysIiKyvpF6bgheLGy4ISkFoLRM8bwyP9Jc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=icUYOgnjp3SmLs3YXxJhJ1MRiDgbFtOnHDnHEGGrVU5UdEqBQqrZwCPcFHCAGqKXZ
 3j4WQiyDlI1IqJzl8Ou7zVwmSwikasjTOo3fMhLOr3q3iby6Zleo+m+6mRWV2YraYP
 C3MgWZGuacL9xIVM4cs+IBct0rWg67vL1pkoqUcWR+LUmtSDz8lmlgsaBRj927kJ8H
 dq3XtJV7/oXp+OmjdCQR/NbzkBuLiqkvOHnVrf4c85xEtGbfJaEKpVt59Q8qZdR4BV
 gh2fTur9ImPeYaCnAIxKUgz9+vsqJfs0KYif4Pb99om0uFEmR5Ddfmn5ZMn2lQinAk
 BlPLJQVpxnhzw==
Message-ID: <sashiko-outbox-270696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] drm/imagination: Relax padding field expectation
 for FW info query IOCTL
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-output_only_ioctl-v3-2-c9d5bc973ce5@imgtec.com>
References: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
 <20261215-output_only_ioctl-v3-2-c9d5bc973ce5@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:40:09 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: stray non-breaking space in pvr_fw_info_get()
  kernel-doc
--

commit 695e1fa58e8632cc026a71491ad9482fea5bf1bf
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Relax padding field expectation for FW info query IOCTL

This patch stops reading and validating the reserved padding field from
userspace in pvr_fw_info_get() since DRM_PVR_DEV_QUERY_FW_INFO_GET is an
output-only query, and updates the minimum object size and UAPI comment
accordingly.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index d620141b5df03..adea3e18e89e3 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c
> @@ -1526,8 +1526,7 @@ pvr_fw_hard_reset(struct pvr_device *pvr_dev)
>   *
>   * Returns:
>   *  * 0 on success, or if size is requested using a NULL pointer, or
> - *  * -%EINVAL if args contained non-zero reserved fields or
> - *    if the input object is smaller than the minimum required, or
> + *=C2=A0 * -%EINVAL if the object is smaller than the minimum required, =
or
>   *  * -%EFAULT if local memory could not be copied to userspace.
>   */

[Severity: Low]
There is a stray UTF-8 non-breaking space (U+00A0) right after the leading
'*' on the added Returns bullet line instead of a regular ASCII space.

Because kernel-doc only strips an ASCII space after '*', the non-breaking
space remains at column 0 and resets leading_space in process_special(),
breaking the reStructuredText bullet list for this line and the following
-%EFAULT entry.  Replacing it with an ASCII space fixes the formatting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-output_onl=
y_ioctl-v3-0-c9d5bc973ce5@imgtec.com?part=3D2
