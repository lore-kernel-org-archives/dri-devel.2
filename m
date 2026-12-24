Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B90606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evOtbccx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A82B210FE03;
	Thu, 24 Dec 2026 09:09:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0554810FE01;
 Thu, 24 Dec 2026 09:09:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 45CEA61B4D;
 Thu, 24 Dec 2026 09:09:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254081F000DA;
 Thu, 24 Dec 2026 09:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103382;
 bh=hrfmLAtr0ZUjkBGv+cYWiG+7vu0lsceEw5LWCWMoMHk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=evOtbccxz5ysurcQlVXQRhsbCmF88NZn5ASOUgFXS+n2LZPDVvPUZX4QGjxggqdlz
 mngU280nSlxQ33LDq6QCV1vtYEt4E7P4C5J8n4jYiEKAzyMgPDvkQumC6gdMsu9NVT
 Xp16MLWP1bLKFo90MggUKy6592y/m45lPrIDf/rHEOc+d1QuE+OXHR9qetuC1+pTI2
 yYbL7vwfaJ/f4svzw/5tL/MnGAU95iF96av/SH8b/Culho8yK4cb1XgeAPMceYdLId
 wABO+xZM0dErekgqteMjOf+0XfbAjJkiJiNfKuuHEJZbMQMlhoAKB9Bei5k9GRpK+A
 80baicJbvYOdQ==
Date: Thu, 24 Dec 2026 10:09:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: iommu@lists.linux.dev, freedreno@lists.freedesktop.org, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Robin Murphy <robin.murphy@arm.com>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>,
 Jason Wang <jasowangio@gmail.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 Jean-Philippe Brucker <jpb@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, virtualization@lists.linux.dev,
 Will Deacon <will@kernel.org>, 
 linux-arm-msm@vger.kernel.org, Sumit Semwal <sumits@kernel.org>, 
 David Airlie <airlied@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sean Paul <sean@poorly.run>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 Conor Dooley <conor+dt@kernel.org>, 
 linaro-mm-sig@lists.linaro.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
Message-ID: <20261224-nostalgic-hippogriff-from-neptune-7152fc@quoll>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 24 Dec 2026 11:27:03 +0530, Jayant Shekhar wrote:
> Add a binding for the Qualcomm DCP VirtIO display function.
> Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> indices, and connections to the external display chain. Firmware-owned
> display resources and internal paths are discovered at runtime.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> ---
>  .../bindings/display/msm/qcom,dcp-power.yaml       | 115 +++++++++++++
>  .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
>  2 files changed, 292 insertions(+)
> 

My bot found errors running 'make DT_CHECKER_FLAGS=-m dt_binding_check'
on your patch (DT_CHECKER_FLAGS is new in v5.13):

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/display/msm/qcom,dcp-power.example.dtb: dcp-power (qcom,dcp-power): virtio@9be8000:iommu-ranges:0: [0,2214592512,0,67108864] is not of type "integer"
	from schema $id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml
Documentation/devicetree/bindings/display/msm/qcom,dcp-power.example.dtb: virtio@9be8000 (virtio,mmio): iommu-ranges:0: [0,2214592512,0,67108864] is not of type "integer"
	from schema $id: http://devicetree.org/schemas/virtio/mmio.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.ozlabs.org/patch/15123705

This check can fail if there are any dependencies. The base for a patch
series is generally the most recent rc1.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit.

