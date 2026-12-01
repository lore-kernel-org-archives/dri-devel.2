Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA08606A330
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9T5WRP0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 329E610FCC8;
	Tue,  1 Dec 2026 20:15:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C90910FCAF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:14:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 032BE41373;
 Tue,  1 Dec 2026 20:14:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29A2A1F0092B;
 Tue,  1 Dec 2026 20:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156098;
 bh=FEZmPrwh/wUBRUQOJ2p20CuRGPMJyP/sQdILvzKMOOQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=T9T5WRP0NLEMuOM4Yy9qyRlMfpL3kcStPjdsBwuWGFplbKaLuCX3Br2YdmvOzAEB4
 CMnDejBD+TFDq9TxbhXpFRIXNxeIIUS1ubLT4lhjOGs5udAaIwDxaCOfgcx9PwL1rx
 HRQWMdxttB/z35+NsXxcNJY12Y3HVUFPlj0i2hex5oDkgHCLs1JQup5AAxPUWzmcVW
 EHxqCnXW9+kVFRSpRyLIRz78HvtXHW6+BYKX1PPKEbXse3dUa9evk36XmybUF7d1DN
 IcIDEpPQ9ADy8r2vtEDsAfYijcpTpd5YfPbq6rdW4xSgfOiU/gOLWLD1fE71mo59Ua
 jlVE1enHAzDEA==
Date: Tue, 1 Dec 2026 14:14:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 2/3] dt-bindings: display: panel: Document Anapass
 ANA38407 DDIC
Message-ID: <179615609623.3094786.17645420090538113886.robh@kernel.org>
References: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
 <20261119-b4-ana38407-v2-2-bddc251bd43f@dxdmail.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-b4-ana38407-v2-2-bddc251bd43f@dxdmail.cc>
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


On Thu, 19 Nov 2026 20:01:13 +0100, Nizat Mikayilli wrote:
> Document the Anapass ANA38407 DDIC and the Samsung AMSA10FA01 panel
> found in the Samsung Galaxy Tab S9 Wi-Fi.
> 
> Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
> ---
>  .../bindings/display/panel/anapass,ana38407.yaml   | 68 ++++++++++++++++++++++
>  MAINTAINERS                                        |  5 ++
>  2 files changed, 73 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

