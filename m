Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243EF606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=courrier-s1 header.b=Vj1kjyB+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A26310E8A9;
	Tue, 29 Dec 2026 17:50:24 +0000 (UTC)
Received: from courrier.aliel.fr (courrier.aliel.fr [65.21.61.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D45C10E8A9
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:50:18 +0000 (UTC)
Message-ID: <4bce4604-f614-4c78-8b36-eaeb04512102@aliel.fr>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aliel.fr;
 s=courrier-s1; t=1798566615;
 bh=tD59vTMrDIOkhdeGPUpwj0EK/fuwm4XxMnnmL9DFztY=;
 h=Date:From:Subject:To:Cc:References:In-Reply-To;
 b=Vj1kjyB+TtKLemO7XR+D8gYgztz/yQtCpF4eFCTovuX7doGiNMQP16/T4Wwhf8qMK
 +qr8L7j0/NreF2S2vN68sk59fLVzlsP3jya/adzmp6JB6iG2P/XsAFp6QQVRuM8j75
 9vSsW97tzEetsPwBgTaVviH9pqbOEoXoOrhcue3U=
Date: Tue, 29 Dec 2026 18:50:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
 <20261229-jade-curassow-of-development-bb9ae6@quoll>
Content-Language: en-US
In-Reply-To: <20261229-jade-curassow-of-development-bb9ae6@quoll>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 09:12, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:28:39PM +0100, Ronald Claveau wrote:
>> Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
>> found on the GXBB, GXL and G12A SoCs, using the following compatible
>> strings:
>>
>>   - amlogic,meson-gxbb-hdmi-tx-phy
>>   - amlogic,meson-gxl-hdmi-tx-phy
>>   - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Since the binding is no longer specific to the Meson8 family, rename it
>> to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.
> 
> Filename must match compatible.
> 

Ok, I will revert to the original name if renaming is discouraged. To
better understand, does the rule for generic names only apply to newly
created files?

According to the bindings guidelines [1] "In case of multiple
compatibles in the binding, use one of the fallbacks or a more generic
name, yet still matching compatible style."


>>
>> Also remove the "clocks" property and drop it from the examples as it is
>> managed by the VPU.
> 
> I don't understand how this is relevant and related. You add new device,
> so old/existing device loses clocks? Really, how?

You're right. Actually the HDMI PHY takes its clock somewhere between
the HDMI PLL dividers OD2 and OD3. As it is not exposed as a standalone
clock in the clock controller bindings yet, I will keep this property
optional in the schema.

[1]
https://docs.kernel.org/devicetree/bindings/writing-bindings.html#typical-cases-and-caveats

-- 
Best regards,
Ronald
