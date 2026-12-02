Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FD7606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HwXIv4p+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8707110E56C;
	Wed,  2 Dec 2026 12:54:10 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15C9B10E56C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:54:04 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jfd486PGQzMllQ;
 Wed, 02 Dec 2026 13:54:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796216040; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wD/y6WmMKPKSbtEHCA0QI185XNcoeXSgqFS4rGc7tfU=;
 b=HwXIv4p+OcmxDEn5In9b+kM3W8HAQfj1Bk11A6QkXxZ4wcj3GTzabW5J6PcN5HhaLLeWj4
 I3luE8Tr0gr17tdaXa+nNDT44mjmOktVs1km1LaatpvvS9z4bh5UQRBGXJVWb7gWoJNc4j
 gBY8oJ2ePsYPc7BgY7QrW1kJvc3u1JgrVLe8/b5e90hZai2aD/DI+I6EkTKTPuTeSsPzOq
 vKx0LTbCfTXG7WGba/Ux4EWmKfqGcWFaGF63ZaLHU4d3I/y4LdhCPP3nNm9lcodWgrt3bj
 CLNl5xGaShVW7El3fCgpz0tnWHx1lxDqREbw3nMjr7U4ZIElzk7ovtBsP9Te9A==
Message-ID: <812d4ff157dfab49a019e85b04f609f10cfcbc5d.camel@mailbox.org>
Subject: Re: [PATCH v4 2/3] drm/sched: Add a
 drm_sched_job_add_dependency_unwrapped() helper
From: Philipp Stanner <phasta@mailbox.org>
To: Boris Brezillon <boris.brezillon@collabora.com>, Steven Price	
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel	
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas
 Zapolskas	 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal	
 <sumit.semwal@linaro.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, Xianzhong Li	
 <xianzhong.li@nxp.com>
Date: Wed, 02 Dec 2026 13:53:58 +0100
In-Reply-To: <20261202-panhtor-dep-skip-v4-2-f84482d7a49c@collabora.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-2-f84482d7a49c@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: ac88e06489544a04de6
X-MBO-RS-META: xif3keozzherjkouhpt9g5pgdk8ekhp8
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 12:34 +0100, Boris Brezillon wrote:
>=20

[=E2=80=A6]

> +/**
> + * drm_sched_job_add_dependency_unwrapped - unwrap the fence (if this is=
 a
> + * container) and add the resulting fences as job dependencies
> + * @job: scheduler job to add the dependencies to
> + * @fence: the dma_fence to add to the list of dependencies.

Not entirely true, this is the container containing the dependencies,
not the actual dependency. Right?

Maybe just call  it "dependencies" or "deps" and below "fence" then
singular, "dep"?

> + *
> + * Note that @fence is consumed in both the success and error cases.
> + *
> + * Returns:

same nit, "Return: "

> + * 0 on success, or an error on failing to expand the array.
> + */
> +int drm_sched_job_add_dependency_unwrapped(struct drm_sched_job *job,
> +					=C2=A0=C2=A0 struct dma_fence *fence)
> +{
> +	struct dma_fence *inner_fence;
> +	int ret;
> +
> +	dma_fence_unwrap_for_each(inner_fence, fence) {
> +		ret =3D drm_sched_job_add_dependency(job, dma_fence_get(inner_fence));
> +		if (ret)
> +			break;
> +	}
> +
> +	dma_fence_put(fence);
> +	return ret;
> +}
> +EXPORT_SYMBOL(drm_sched_job_add_dependency_unwrapped);


But makes sense to me.

With the docu:

Reviewed-by: Philipp Stanner <phasta@kernel.org>
