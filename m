Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E329606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6CyQngI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 819AB10F093;
	Mon, 30 Nov 2026 13:59:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 730B610F060;
 Mon, 30 Nov 2026 13:59:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 44E0A62104;
 Mon, 30 Nov 2026 13:59:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AFE21F000C1;
 Mon, 30 Nov 2026 13:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796047149;
 bh=/hQzz2wYB9cQCS0O4twnhgb1olfZc2EQZUlN9vaM1fk=;
 h=Date:From:Cc:To:In-Reply-To:References:Subject;
 b=O6CyQngINGI+zgNKJnJ05i1/hNxFLaT/fivXjQaAMlpG5Lt9XiKJ8uzlnArSbUbmX
 JOoiKAN5BabOXd9iWou43WosO8trSOt1wtV9K1tMOLfz1BvXRtvaRh+wc/1KxYTasC
 xYWRRM8naH4J3faPp4wa7vD3xbLX1yh/SwnFZhRQ8RqF3gPw51+T1bFJCtNI9WIxoB
 t0NKmpKt3Wkc81qrMGx68thA1t2WkpRrPsSkIuYWPIg3jw1NiRdUL3WngKHouWj6of
 F4+BdNgb+eQqArCnScOaPPgzUfBYVt5oj1fSEL0xhU239etP8aMqQAyWUuzEFPAJkz
 0p1SomnkNoG/g==
Date: Mon, 30 Nov 2026 07:59:07 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Sean Paul <sean@poorly.run>, Abel Vesa <abelvesa@kernel.org>, 
 linaro-mm-sig@lists.linaro.org, Sumit Semwal <sumit.semwal@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor+dt@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 devicetree@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-media@vger.kernel.org, Philipp Stanner <phasta@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, freedreno@lists.freedesktop.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mahadevan P <mahap@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, David Airlie <airlied@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Flemin Jose <flemin.jose@oss.qualcomm.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
In-Reply-To: <20261126-jshekhar-v3-dcp-v3-1-f1e9d7505039@oss.qualcomm.com>
References: <20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com>
 <20261126-jshekhar-v3-dcp-v3-1-f1e9d7505039@oss.qualcomm.com>
Message-Id: <179604700082.3822983.825697126174928116.robh@kernel.org>
Subject: Re: [PATCH v3 01/21] dt-bindings: display: msm: Add Qualcomm DCP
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 11:59:09 +0530, Jayant Shekhar wrote:
> Add a binding for the Qualcomm DCP VirtIO display function.
> Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> indices, and connections to the external display chain. Firmware-owned
> display resources and internal paths are discovered at runtime.
> 
> Assisted-by: LLM
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 159 +++++++++++++++++++++
>  1 file changed, 159 insertions(+)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/virtio/qcom,dcp-virtio.example.dtb: virtio@9be8000 (qcom,dcp-virtio): iommu-ranges: [[0,2214592512,0,67108864]] has less than 4 items
	from schema $id: http://devicetree.org/schemas/virtio/qcom,dcp-virtio.yaml
Documentation/devicetree/bindings/virtio/qcom,dcp-virtio.example.dtb: virtio@9be8000 (qcom,dcp-virtio): iommu-ranges:0: [0,2214592512,0,67108864] is not of type "integer"
	from schema $id: http://devicetree.org/schemas/virtio/qcom,dcp-virtio.yaml
Documentation/devicetree/bindings/virtio/qcom,dcp-virtio.example.dtb: virtio@9be8000 (qcom,dcp-virtio): iommu-ranges:0: [0,2214592512,0,67108864] is not of type "integer"
	from schema $id: http://devicetree.org/schemas/virtio/qcom,dcp-virtio.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261126-jshekhar-v3-dcp-v3-1-f1e9d7505039@oss.qualcomm.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

