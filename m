Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73478606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxR2Tk3I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3D9289FF9;
	Thu, 17 Dec 2026 23:22:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB90410E6A9
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:22:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D05D76117C;
 Thu, 17 Dec 2026 23:22:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BC41F000D9;
 Thu, 17 Dec 2026 23:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797549747;
 bh=7On78J0zuRtG2zvNXhx7rx3WjFfziMedKfNNpduGJf4=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=QxR2Tk3IPQgvW8xWy37eunQTvnfB0Q9WFJuJ5sEFZ9yWLUU3pWKqUZ51tpkIJmRaI
 DiGk6FglaRucYALrQ/zNbbNhJvvWRMjJ8lWbkf5qUyfNukpnOq/xBu0uZ4EM2fioca
 HKsziuWGpfUCo0EIE3l6360lNo+OTWgHKF2wSbpQunDzC0nCZxk1OmkizYT7HrB1fU
 Yqr1GwkCeD3mEH1fXsN4URltqzV4OX6/VuWwjL/Ke+MSNmL1l/dFA9lJUosCDC2KKS
 10Gu7XD47oxcqMGLjDktsbncRRlKB2Jsz9497dPgZjoe/zVb+Oog+bpTDAu34P8ObP
 4iq86RkZwE5yA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 00:22:22 +0100
Message-Id: <DNNE7BQSB1YS.3AG99MZP6B3W3@kernel.org>
Subject: Re: linux-next: switch to the unified DRM branch
Cc: "Dave Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Jani Nikula"
 <jani.nikula@linux.intel.com>, "Joonas Lahtinen"
 <joonas.lahtinen@linux.intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>,
 "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Alice Ryhl" <aliceryhl@google.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, <dri-devel@lists.freedesktop.org>,
 <linux-next@vger.kernel.org>
To: "Mark Brown" <broonie@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
 <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
 <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>
In-Reply-To: <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 7:39 PM CET, Mark Brown wrote:
> On Fri, Dec 11, 2026 at 08:09:13PM +0100, Danilo Krummrich wrote:
>
>> drm-tip/drm-for-linux-next-fixes [1] is now available, it combines the f=
ollowing
>> trees:
>
> I've added this, it'll be be there from tomorrow and the trees it
> contains removed.

Thanks, you can also remove drm-misc/for-linux-next, it is now covered by
drm-tip/drm-for-linux-next.

Thanks,
Danilo
