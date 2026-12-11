Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90152606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDiXBy6r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04A0D10E313;
	Fri, 11 Dec 2026 08:18:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0004710E313
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:18:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A332612C0;
 Fri, 11 Dec 2026 08:18:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D771F0092B;
 Fri, 11 Dec 2026 08:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796977102;
 bh=PqBnNCMzysRW7+Q6TobRB1NUwB3pfPZggShau6Cgc1Y=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=MDiXBy6rTqm2uz2lO3oVOc20dAqCjubKpT+wQmxVve+3829Sxj9bEJAIqpf64sRsI
 tb4yQGCFE2EmkXFgmXxotvKF21ahwnLl7tJ7qQ0dR203T1voGWJMRv0fsI18npBKfH
 SySB0uIEFGdQkEtAYKJbQE6kwh8ndNdwXc5tzrg+iRk5fHT5yjt6alpb/P1XtSPicd
 63mfuuT0xGg3Z41YtO+lQOFNUrM3n5LTNUwcZJ+lO+37srrGFL/lDPmGr4nOtuAgsU
 G8VinybU+1pAhAqjbO5tTmDF5wpTIybIbvddjGV1ddH9jfRMLRgqeihi9hR31enwaZ
 EMpHnwcQABhfg==
Message-ID: <40e699cc-62a7-4d78-9b3d-c3c41b4063da@kernel.org>
Date: Fri, 11 Dec 2026 10:17:58 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/10] drm/panel: novatek-nt36672e: Add SM8450 HDK
 display card
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Ritesh Kumar <quic_riteshk@quicinc.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
From: Vladimir Zapolskiy <vz@kernel.org>
In-Reply-To: <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil.

On 12/8/26 09:34, Neil Armstrong wrote:
> On 11/26/26 14:44, Vladimir Zapolskiy wrote:
>> The series extends the NT36672E binding and driver to support the panel
>> module, and adds a device tree overlay for the SM8450 HDK display card.
>>
>> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
>> module based on the Novatek NT36672E display driver IC. Unlike the panel
>> module, which is supported by the NT36672E panel driver on the QCM6490
>> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
>> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
>> Compression, therefore a new panel configuration sequence is needed.
>>
>> The initialization sequence, the display timings and the DSC parameters
>> of the display card panel are taken from the Qualcomm display device
>> tree source for the panel:
>>
>>     https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>>     tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>>     display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
>>
>> The integrated touchscreen controller of the display card is not
>> described, since there is no binding or driver support for it yet.
>>
>> Changes from v1 to v2:
>> - updated the dt example instead of adding reset-gpios documentation,
>>     and the GPIO polarity is now corrected by added gpiolib-of quirk,
>> - moved allOf to the end of the binding (Krzysztof),
>> - reworded the C-PHY link description in the overlay commit (Konrad),
>> - rebased on next-20261125, and collected the gained tags.
>>
>> Link to v1:
>> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
>>
>> Vladimir Zapolskiy (10):
>>     dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>>     dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>>     drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>>     drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>>     drm/panel: novatek-nt36672e: Support the bias enable GPIO
>>     drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>>     drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>>     arm64: dts: qcom: sm8450-hdk: Add display card overlay
>>     arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>>     arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
>>
>>    .../display/panel/novatek,nt36672e.yaml       |  40 +-
>>    arch/arm64/boot/dts/qcom/Makefile             |   4 +
>>    arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>>    .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>>    drivers/gpio/gpiolib-of.c                     |   9 +
>>    drivers/gpu/drm/panel/Kconfig                 |   8 +-
>>    .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>>    7 files changed, 772 insertions(+), 56 deletions(-)
>>    create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
>>
> 
> I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
> the reste for Bjorn.
> 

I believe patches 1-7 are ready for picking up now, if it's not too late.

-- 
Best wishes,
Vladimir
