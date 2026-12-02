Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23535606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ezJCj7YG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 883BC10E843;
	Wed,  2 Dec 2026 13:47:41 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E33E10E843
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796219253;
 bh=OH2xPEvficnM99tWtKpoVS466piolu/9bEcYK39dDuk=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=ezJCj7YGoKSG405FjB6i01kTG5VajmUsYwy8H9dWyH02XOb+s7kYe62hJ6Zoa1Mcr
 Di830QbT4yBB1rQHdhFcPBtvAlFa/7PoJ466SsWs7Cb075rVuJDGCt5uPSangakBiw
 gePoA+wufpCvdhmYpW8ZH3Kuh+odRlGv7+34tKhN6bhA4VKKEp2xiFw0O0g+kq7z5Y
 33CYAx64r4FOwDOWfGSTKKe05el70a4cj0aN8CkQc04MW4zCjVJkC1XJDa2/ClUW3h
 YFVZpHhnxM4fYTY61vB4XjwfspykY+n4aABb3Zn5De6yfJff9lMkLj4egvxcIS03oA
 Fhd0eDyv0+Jzw==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id EE3E217E079B;
 Wed, 02 Dec 2026 14:47:32 +0100 (CET)
Date: Wed, 2 Dec 2026 14:47:27 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Philipp Stanner <phasta@mailbox.org>
Cc: phasta@kernel.org, Steven Price	 <steven.price@arm.com>, Liviu Dudau
 <liviu.dudau@arm.com>, Akash Goel	 <akash.goel@arm.com>, Karunika Choo
 <karunika.choo@arm.com>, Lukas Zapolskas	 <lukas.zapolskas@arm.com>, Chris
 Diamand <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie  <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal	 <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?=	 <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, Xianzhong Li	
 <xianzhong.li@nxp.com>
Subject: Re: [PATCH v4 2/3] drm/sched: Add a
 drm_sched_job_add_dependency_unwrapped() helper
Message-ID: <20261202144727.71174d87@fedora1.home>
In-Reply-To: <812d4ff157dfab49a019e85b04f609f10cfcbc5d.camel@mailbox.org>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-2-f84482d7a49c@collabora.com>
 <812d4ff157dfab49a019e85b04f609f10cfcbc5d.camel@mailbox.org>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 13:53:58 +0100
Philipp Stanner <phasta@mailbox.org> wrote:

> On Wed, 2026-12-02 at 12:34 +0100, Boris Brezillon wrote:
> >  =20
>=20
> [=E2=80=A6]
>=20
> > +/**
> > + * drm_sched_job_add_dependency_unwrapped - unwrap the fence (if this =
is a
> > + * container) and add the resulting fences as job dependencies
> > + * @job: scheduler job to add the dependencies to
> > + * @fence: the dma_fence to add to the list of dependencies. =20
>=20
> Not entirely true, this is the container containing the dependencies,
> not the actual dependency. Right?

It can be both: if it's a container fence, it's what you say, but if
it's a singular fence, the fence is added directly to the XArray. It's a
bit hard to express that in a short sentence, unfortunately...

>=20
> Maybe just call  it "dependencies" or "deps" and below "fence" then
> singular, "dep"?

Well, the fact it can be both a singular fence or a container makes me
think we should keep the naming vague enough to apply to both. When you
think about it, it is a single dependency we get passed. We just
extract non-container fences out of it when we're being passed a
container, and add the resulting fences get added the dep list.

>=20
> > + *
> > + * Note that @fence is consumed in both the success and error cases.
> > + *
> > + * Returns: =20
>=20
> same nit, "Return: "

Will fix.

>=20
> > + * 0 on success, or an error on failing to expand the array.
> > + */
> > +int drm_sched_job_add_dependency_unwrapped(struct drm_sched_job *job,
> > +					=C2=A0=C2=A0 struct dma_fence *fence)
> > +{
> > +	struct dma_fence *inner_fence;
> > +	int ret;
> > +
> > +	dma_fence_unwrap_for_each(inner_fence, fence) {
> > +		ret =3D drm_sched_job_add_dependency(job, dma_fence_get(inner_fence)=
);
> > +		if (ret)
> > +			break;
> > +	}
> > +
> > +	dma_fence_put(fence);
> > +	return ret;
> > +}
> > +EXPORT_SYMBOL(drm_sched_job_add_dependency_unwrapped); =20
>=20
>=20
> But makes sense to me.
>=20
> With the docu:
>=20
> Reviewed-by: Philipp Stanner <phasta@kernel.org>

Thanks for the review.

Boris

