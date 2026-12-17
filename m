Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95219606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLnJ3M6D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DB0F10EFDA;
	Thu, 17 Dec 2026 13:45:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 052A510EFDA
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:45:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2273D62582;
 Thu, 17 Dec 2026 13:45:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B091F00936;
 Thu, 17 Dec 2026 13:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797515117;
 bh=uYKTngeLR9h/8dsWcF5gmUJWxc9pKvU/xs9D0jy7Fi8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=mLnJ3M6DdhedP19saKvzd+mZUuteM31w6KgN2LQ1RU8+5whlKQXvW/pSzhlA1UQK9
 g1KkfvRGl2Iw4H0EjBz7MOCMRRdLZSMqu3p/NGWjBdeTOgBY/5WEU2wCgpPjYYMAHx
 xOcCAvhYT4pKFkKd7Frt5P1feksmEZJbjhIpnUvwQFRHb9Pm+QVmWG8XSShwEXVMZz
 f3cHL5AdVvWQzYeYfG2r4otx6JatqG0HVdiT0OGFqCEsLMcRIafaoeQrtrYms0l/mN
 mn4mY/sWRRlCJ/juflbDTd8MO6YKvgWcAzxw4HhPcGJTFWN/qpTI12Z3+r1kPtbWhf
 elBfNt0VAiW+A==
Date: Thu, 17 Dec 2026 07:45:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-tegra@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, devicetree@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>,
 Maxime Ripard <mripard@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 David Airlie <airlied@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>
Subject: Re: [PATCH v11 08/13] dt-bindings: display: tegra: Document Tegra20
 RGB port
Message-ID: <179751511466.3713350.13939689071627770450.robh@kernel.org>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-9-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216154956.405944-9-clamor95@gmail.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 16 Dec 2026 17:49:51 +0200, Svyatoslav Ryhel wrote:
> Document the single port used for the RGB output link. This property is
> already used in device trees, but was not documented.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

