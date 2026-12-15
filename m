Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF78606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1GHGXds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1226010E560;
	Tue, 15 Dec 2026 12:42:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6D5310E560
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:41:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EDEAE600F5;
 Tue, 15 Dec 2026 12:41:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933DC1F00936;
 Tue, 15 Dec 2026 12:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797338514;
 bh=DmGJ8lhSncbCUNVV6Pgc5cb0mhzQ8TgMIOTe1mv9TbU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n1GHGXdss5nv3kVgwwu3dlF2hmRDPfEH9y8652TvvQaFxqZX5es/wYHBW7tnl2CAz
 JI5gManWZKvRTWd+H5yP6eryJdsO5E7V1mEz4SjczVtTo/fiDB8Y7NliGpCVDDkNFJ
 yWbwcVptXMUWw3qHN3vLX/4ycBMtzr/nRKhWJbLnbao+woySbxcu9Ncb0qET4mrTre
 ket/CTwSolXqOV3r6Kc3iE21l+L2TV6VJT9BkOjaDrpH8gPuW3ycwItJKmmtCCVx4N
 SxkzYNqS10CtWJNySYb5j4q2tUtE/8FzSldPECw5JasCUwfmBNFVYucsyUkUBSwcw2
 kBYGFVzqQa+Ew==
Message-ID: <sashiko-outbox-270604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/imagination: Relax padding field expectation
 for FW info query IOCTL
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-output_only_ioctl-v2-2-90b6a90e4b7b@imgtec.com>
References: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
 <20261215-output_only_ioctl-v2-2-90b6a90e4b7b@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:41:54 +0000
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
- [Low] drm/imagination: malformed Returns kernel-doc on
  pvr_fw_info_get()
--

commit 5e3f654984f9c90e635cd9b91431e262071d5ec5
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Relax padding field expectation for FW info query IOCTL

This commit removes the input copy and zero-padding check from
pvr_fw_info_get() and lowers the minimum object size of
struct drm_pvr_dev_query_fw_info to exclude _padding_4.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index d620141b5df03..a5291a62bf409 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c
> @@ -1526,7 +1526,6 @@ pvr_fw_hard_reset(struct pvr_device *pvr_dev)
>   *
>   * Returns:
>   *  * 0 on success, or if size is requested using a NULL pointer, or
> - *  * -%EINVAL if args contained non-zero reserved fields or
>   *    if the input object is smaller than the minimum required, or
>   *  * -%EFAULT if local memory could not be copied to userspace.
>   */

[Severity: Low]
Does deleting only the first line of the -%EINVAL bullet leave the
Returns comment saying pvr_fw_info_get() returns 0 when the object is
smaller than the minimum required?

PVR_UOBJ_SET() -> pvr_set_uobj() still returns -EINVAL when args->size
is smaller than PVR_UOBJ_MIN_SIZE(fw_info).  Restoring the -%EINVAL
bullet for the undersized object case (and dropping "input" since
pvr_fw_info_get() no longer reads userspace input) would match the code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-output_onl=
y_ioctl-v2-0-90b6a90e4b7b@imgtec.com?part=3D2
