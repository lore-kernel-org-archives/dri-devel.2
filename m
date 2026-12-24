Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9750D606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzoDjceY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0789D10FDFE;
	Thu, 24 Dec 2026 09:09:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94C8D10FDFE;
 Thu, 24 Dec 2026 09:09:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6EAFE61B38;
 Thu, 24 Dec 2026 09:09:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120221F000DB;
 Thu, 24 Dec 2026 09:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103353;
 bh=puYkeghfpgWp61YDXqCDNy07lvuM1q1Y1RqfZK08eeg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=WzoDjceYQalrx+q1f+kmDBYyYHnNz9W7bLRQYpU07UtbAP16jZKk2moc4HEctvXoF
 UkX/EGZ9hBfOt/zjfgC9+om7ug0t1aEZ31zNM+ZiPWNC+xA1BV3YqMTf+1+Azz8wpo
 ne3UMXaZtQLdp9w4VeT/ehQ6ef47JwNkPYAOhhPxaZxGHky7/q8+piVg9Tl86ypd61
 Mez9An+RIQ20slFBTUoc6xabhWVjYv2R1az0m243WFdLDsc4U6OuYdtN9OCmUw6iad
 LEecU9LqP7DSPwNecJIj/1+7C3zjm/ecwqh7yjJTbnZQtLC3Kd5X99V79Nt9qqNQp5
 c1eZtNIAvcm4w==
Date: Thu, 24 Dec 2026 10:09:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Jean-Philippe Brucker <jpb@kernel.org>, Sumit Semwal <sumits@kernel.org>, 
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
Message-ID: <20261224-tidy-meteoric-perch-7bfecd@quoll>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
> +maintainers:
> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> +
> +description: |
> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
> +  channel used for power notifications. The VirtIO-MMIO device is described
> +  as a child in the DCP address space and references the DCP power domain.
> +
> +properties:
> +  compatible:
> +    const: qcom,dcp-power
> +
> +  '#power-domain-cells':
> +    const: 0

Drop, not a power domain provider.

> +
> +  '#address-cells':
> +    const: 2
> +
> +  '#size-cells':
> +    const: 2
> +
> +  ranges: true
> +
> +  mboxes:
> +    maxItems: 1
> +
> +  mbox-names:
> +    const: dcp-power-tx

Drop

> +
> +  interrupts-extended:

From where did you take such code?

> +    maxItems: 1
> +    description: IPCC interrupt used for power-notification acknowledgements.
> +
> +  interrupt-names:
> +    const: dcp-power-rx

Drop

> +
> +patternProperties:
> +  '^virtio@[0-9a-f]+$':

Best regards,
Krzysztof

