Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC92C606A682
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7HiKXvU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DF8910F4B4;
	Mon,  7 Dec 2026 16:45:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57EDE10F4B4
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:45:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0F87449AC;
 Mon,  7 Dec 2026 16:45:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916121F00A07;
 Mon,  7 Dec 2026 16:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796661946;
 bh=Rwc5MT3wezNX1zi5/tKva8RAuj5HlnepibzsZfyhiis=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=O7HiKXvUzhdQ3aU7x32mw2v5/Aaxga+dg5cGjrt89W3iEjdq5eBsOQCFQLs6aQimE
 NQzPsh8E9Wrzp7NsX42C2Zf1LRVRkomcqzxMC3sqElZwoG1VKslyURtGQ4XQ/43Kwy
 1LyHSAeev4Ach6vn41VKRJWSVSUtYIczFLiSFKgIEHNRjWO8el6sfgw6vUdbsqLmUm
 Cq4QxWUVmEkXkX/J3U6ycwrb0WX7GUccZtkJ58s2IPHDHIfvxUrFVtg3N6F6SaPLo4
 mHxnA/6r7jhbx0kutnLbd4lVzgnBSFW/2qnGODQ6IaNKd+BpxIkSZqludBRLh1NMOo
 nXnWG+8lAzpKA==
Date: Mon, 7 Dec 2026 10:45:44 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-input@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 dri-devel@lists.freedesktop.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v6 4/6] dt-bindings: input: touchscreen: add LG SW42902
Message-ID: <179666194432.980222.16157092104194349871.robh@kernel.org>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
 <20261125032802.8460-5-rofikcoga@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125032802.8460-5-rofikcoga@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 04:28:00 +0100, Abdur Rofik wrote:
> Document the LG SW42902 I2C touchscreen controller, including
> its interrupt, reset GPIO, power supplies, and panel touch properties.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 78 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

