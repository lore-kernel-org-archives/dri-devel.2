Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDBE606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPZOj5Bl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5434510E44B;
	Mon, 28 Dec 2026 05:49:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5184A10E44B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:49:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1779D60DD3;
 Mon, 28 Dec 2026 05:49:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5EA1F000D9;
 Mon, 28 Dec 2026 05:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798436981;
 bh=/LgswxBvDV3jeIGPvGSYBFoVMQhIMP8X0xSonM901zk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TPZOj5Blw4puEvxCPMngYDsjXRaPNzx+6xqGLNu+kvRHu3KVR3zpUyy6P1wXnicP2
 2/Y0QiWGbJLethnryopdocrELeuY8N4nRp9LEknRiw/sGV8dkvmiHp0aomkxI+sVNR
 mT/Rvg9wFrcy4hFdVX3theFTphZIO02f+5vqMyAjuqDadcsnDYDv+pG3EGnSS7BCLh
 hrrKWWmOzttN0YxoweOsB5CiejdyU3VgirAytb0R1SL2enMtSPa8+UAxGBu/1nKf0i
 7Fju9iKILTMPv06x54biEEjFUyCPX+Au2uT3j1e8j0CdOXjsIq4WGaCDPaqiczfRew
 joP8jOIJ21M+Q==
Message-ID: <sashiko-outbox-290008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/26] accel/qda: Add UAPI header and DSP query ioctl
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-5-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-5-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:49:41 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/qda: struct drm_qda_query lacks padding and 64-bit
  alignment
- [Low] accel/qda: qda.rst example references q.dsp_name instead of
  q.payload.dsp_name
--

commit bcd978aba22f0b61b9c3f2e01462aa7584c99d63
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add UAPI header and DSP query ioctl

This commit adds the UAPI header for the QDA accelerator driver and
implements the DRM_IOCTL_QDA_QUERY ioctl to return the DSP domain name
for a given accel node.

> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> new file mode 100644
> index 0000000000000..e99b024d9c040
> --- /dev/null
> +++ b/include/uapi/drm/qda_accel.h
> @@ -0,0 +1,60 @@
[ ... ]
> + * kernel apart from one that returned nothing. @payload.reserved fixes =
the
> + * size of the structure, so adding a query type does not change the ABI.
> + */
> +struct drm_qda_query {
> +	__u32 query_type;
> +	union {
> +		__u8 dsp_name[16];
> +		__u8 reserved[28];
> +	} payload;
> +};

[Severity: Medium]
Can struct drm_qda_query break the ABI if a future query type adds a 64-bit
member to payload?

Right now payload starts at offset 4 with 1-byte alignment in a 32-byte
struct.  Adding any __u64 or __s64 field (such as a user pointer) raises its
alignment to 8 on 64-bit and ARM32 EABI, inserting 4 bytes of implicit
padding after query_type and growing the struct to 40 bytes.

That would shift existing payload fields, change the size encoded in
DRM_IOCTL_QDA_QUERY, and diverge from 32-bit x86 where __u64 is 4-byte
aligned.  Adding an explicit __u32 pad (verified zero in qda_ioctl_query())
and making payload.reserved a __u64 array would keep the layout stable.

[Severity: Low]
The usage example in Documentation/accel/qda/qda.rst references q.dsp_name
instead of q.payload.dsp_name, which does not match the named payload union
here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D5
