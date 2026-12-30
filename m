Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC45606A68C
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:04:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 364AB10E390;
	Wed, 30 Dec 2026 14:04:10 +0000 (UTC)
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4029D10E390
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:04:09 +0000 (UTC)
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 06:04:03 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <khilman@baylibre.com>, <jbrunet@baylibre.com>,
 <martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
Date: Wed, 30 Dec 2026 14:03:50 +0000
Message-ID: <20261230140350.1299809-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230-imperial-delightful-seal-fef4ff@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
 <20261230-imperial-delightful-seal-fef4ff@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 09:40:49 +0100, Krzysztof Kozlowski wrote:
> On Tue, Dec 29, 2026 at 08:50:34AM +0000, Cheng Li wrote:
> >   GXM reuses the GXL programming interface and is therefore described using
> >   the amlogic,meson-gxl-cvbs-dac compatible.
>
> Do not write schema in free form text.

Ack, I'll remove that sentence from description in v4 and express it in
compatible below.

> > properties:
> >   compatible:
> >     enum:
> >       - amlogic,meson8-cvbs-dac
> >       - amlogic,meson8b-cvbs-dac
> >       - amlogic,meson-gxbb-cvbs-dac
> >       - amlogic,meson-gxl-cvbs-dac
> >       - amlogic,meson-g12a-cvbs-dac
> >       - amlogic,meson-s4-cvbs-dac
>
> What happened with the fallback compatible? First you claim ALL of these
> were compatible. Now you claim NOTHING is compatible.

Sorry, I misread your v2 comment and dropped all fallbacks instead of
only removing the generic one. The register layouts and programming
differ between meson8, gxbb, gxl, g12a and s4, while gxm matches gxl
and meson8b matches meson8 in the driver. In v4 I'll use:

  compatible:
    oneOf:
      - enum:
          - amlogic,meson8-cvbs-dac
          - amlogic,meson-gxbb-cvbs-dac
          - amlogic,meson-gxl-cvbs-dac
          - amlogic,meson-g12a-cvbs-dac
          - amlogic,meson-s4-cvbs-dac
      - items:
          - const: amlogic,meson-gxm-cvbs-dac
          - const: amlogic,meson-gxl-cvbs-dac
      - items:
          - const: amlogic,meson8b-cvbs-dac
          - const: amlogic,meson8-cvbs-dac

> This is just confusing and with several comments unaddressed I am
> assuming you just send us slop.

Fair enough. I already dropped $nodename, trimmed the parent syscon
text, reduced to one example and updated the HHI sysctrl example in v3,
and ran dt_binding_check/CHECK_DTBS=y, though I missed the free-form
text and over-corrected the fallback compatible. I'll fix both and
wait for any other reviews before sending v4 next week.

Best regards,
Cheng Li
