Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BCC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhfzPKDr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD4FD10E4AA;
	Tue, 15 Dec 2026 04:50:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93DF310E4AA;
 Tue, 15 Dec 2026 04:50:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4F322416DC;
 Tue, 15 Dec 2026 04:50:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5418A1F00936;
 Tue, 15 Dec 2026 04:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310223;
 bh=YgTlR0/OIj79PhyicBZ0HX6XyOBdy1TFOhujsk/Myfo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=XhfzPKDrIPwc7+Hqa/QjAh9oS04mAS6PrLep7lDAh9NuOeCtqcd+MNr91Fad3xAHy
 oxGtXECvlMUb29ka9Nm0f4IdMRfU+PlQtrdlfhqWyyrOT8nMO2V1KJZ1vlyzdC5Rxk
 SGwRAVA2WKFLGVN8HsPAMqI+7K02s6F8r2x0iLTveJh++LfU01uBUphB0Rzj4MODw7
 bCjKoFTfcaDT88IHZFtN8G7BjqWGUrMfG+k/YD/WbGdafvwFtV+4gfOtWYjPUPnv02
 pazKPndOkZvMth+XhnBccLuLAxQHYiMsy1NsVXEr64fzj7QWSiiZlG5u0EXg4nlRpT
 Xo1eEvBy6NFSA==
Date: Tue, 15 Dec 2026 05:50:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 konradybcio@kernel.org, lumag@kernel.org, abelvesa@kernel.org, 
 Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Message-ID: <20261215-married-asp-of-artistry-bc5aed@quoll>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:58:30PM +0800, Qianhui Xu wrote:
> Some platforms provide more than one reset for the MDSS hardware block.

Only some? But you change it for everyone. You need to restrict such
properties per each variants.

Best regards,
Krzysztof

