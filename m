Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89AC606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 11:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap5svJ1r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FCAB10E0CA;
	Thu, 31 Dec 2026 11:25:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A91310E084;
 Thu, 31 Dec 2026 11:25:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 180CB60136;
 Thu, 31 Dec 2026 11:25:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96AD81F00AC4;
 Thu, 31 Dec 2026 11:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798716336;
 bh=j6uv3HJPMGx0vse0QfSM78nJKYoZVl2Z+MmQHaIQTXc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ap5svJ1rUTLjOngPTc1lStdGCbpoX9XvFaK5qz9tJI9efjWVkHRXI4lbu7u8z4hPP
 1aPlc0jK9FGoTyX4pv32egB19CrgiiysdMpE/7xonbNMny0uXXSL3WOEtSnwI+1z4E
 wGfNKp/10spUvHhUkiPSUHWzkH2B7XHZr0lqv4yMW0ZLs62HjBH92y/gl8uq8wAxJM
 b3zmY298p1++dB7UieFVtPolHJzpHep8HBL32+cp4Z1Yi/NIZb0liXlXdDNDCOxweA
 0ltPBzeUhmZn+4ysSJZ0p8qhrsEadiLg8VcBlUvAdz9eseIMvIzuAkUqkSovsVeKMg
 nJF7+rgSt31jQ==
Date: Thu, 31 Dec 2026 12:25:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org, 
 Dmitry Baryshkov <lumag@kernel.org>, Rob Herring <robh@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, devicetree@vger.kernel.org,
 David Airlie <airlied@gmail.com>, 
 Maxime Ripard <mripard@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Simona Vetter <simona@ffwll.ch>, Konrad Dybcio <konradybcio@kernel.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>,
 Bjorn Andersson <andersson@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 dri-devel@lists.freedesktop.org, 
 Thomas Zimmermann <tzimmermann@suse.de>, Abel Vesa <abelvesa@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 06/10] dt-bindings: display/msm: Document Adreno a735 GPU
 and GMU
Message-ID: <20261231-purring-lionfish-of-vigor-d07e0a@quoll>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-6-e21650131973@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-nord-gpu-2-v1-6-e21650131973@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 31 Dec 2026 10:26:28 +0530, Akhil P Oommen wrote:
> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
> 
> Adreno 735 is the second GPU in the Qualcomm Nord SoC and belongs to the
> A7xx Gen2 family. Its GMU has the same registers and clocks as the
> Adreno 753 one.
> 
> Document the qcom,adreno-43030e01 GPU compatible and extend the
> qcom,adreno-gmu-753.1 constraint block to also cover
> qcom,adreno-gmu-735.1.
> 
> Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/display/msm/gmu.yaml | 5 ++++-
>  Documentation/devicetree/bindings/display/msm/gpu.yaml | 1 +
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




