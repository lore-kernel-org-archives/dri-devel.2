Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1A4606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYBHVBF0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FFA910E7EC;
	Tue,  8 Dec 2026 19:11:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D059B10E809
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:11:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A051840D7A;
 Tue,  8 Dec 2026 19:11:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539E61F0092B;
 Tue,  8 Dec 2026 19:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796757090;
 bh=HtDqxHNl/n/JXDG22zLgPqVsCv6Kglq7gnGBLxDa9wc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=cYBHVBF0PgFew5JKC7N14HBf6sRSWhyBFC+ZTOWDXOYpDsIqzcgiK+ldFgCFE9kQY
 3t/Iv8JSZtBbXPhpMAxla8P74EpIOOar184e93MU2uhPT11WiH2/npyIoz64BLi0N8
 ajL6QJ0pVL9jmF6X+ezqt1dm3+iVNms41sy5QXbFPaChDCd5HXAXCOvq1JHqK5ndtf
 T77eEs7qLOMgzIMvGdaxvYMV0zgDHJ4zaMpI1UpRNCaf5VsLPTqrZAkqo7CYXHzg6+
 p1E+UQllx16ECH0fMnVrqedEkiu3v1DWFKTOSQ781DIFnDezmkJ/vRFq1LQTHA1OS1
 /hQH0dlTsCbAg==
Date: Tue, 8 Dec 2026 13:11:28 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Robert Foss <rfoss@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Simona Vetter <simona@ffwll.ch>, Conor Dooley <conor+dt@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display: bridge: Add Lontium LT9721
 HDMI to eDP bridge
Message-ID: <179675707020.1921315.2633684535413444618.robh@kernel.org>
References: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
 <20261202235516.10007-2-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202235516.10007-2-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 00:55:15 +0100, Gianfranco Mariotti wrote:
> Document the Lontium LT9721 HDMI 1.4 to 1/2/4-lane eDP 1.4 bridge
> device tree binding, including power supplies, reset GPIO, OF graph
> input/output endpoints with lane/polarity remapping, and the DP AUX bus.
> 
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  .../display/bridge/lontium,lt9721.yaml        | 169 ++++++++++++++++++
>  MAINTAINERS                                   |   7 +
>  2 files changed, 176 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

