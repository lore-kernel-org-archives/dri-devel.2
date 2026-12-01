Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37CB606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgCBnWuP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34FD210FDC3;
	Tue,  1 Dec 2026 23:07:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3218210E468;
 Tue,  1 Dec 2026 23:07:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6B5240285;
 Tue,  1 Dec 2026 23:07:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C21F000C1;
 Tue,  1 Dec 2026 23:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796166420;
 bh=PdfRGkHXWf7qtTmKuZU28Z8MWJYu1SFuALxs2c1NNGY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MgCBnWuPzxcWanN+19N/y52mK9FXM7gu05BN7KtJqZuBgfAGdcyqaYYsu2oX2C+TT
 bjZVyb4PodSqcGu/Qct7Zd60Hih64OanFKKwIi9BEzvGt31aOe35TIMFxninf6XyDN
 C3k+ldqmjLsNLC7DyywX4bDD0YMnxPhl96u9M3m7SPe/5DFfQ/QCqi0ayVsN8YIIUr
 v4fVpz9WEJabFudqlbwtKXehtx4cbLdqwDq/qrV9nCgfRcOdgPc6HxJANgjJpP8i3w
 mZdl0WwP/KR+v07bMJmtX3HLt42SVvhfG++/5Rd+zfNtQtvYk2kH9SZIx7B59n52Lb
 9QPJYUb1tCNnw==
Date: Tue, 1 Dec 2026 17:06:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, devicetree@vger.kernel.org,
 Simona Vetter <simona@ffwll.ch>, Jessica Zhang <jesszhan0024@gmail.com>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 freedreno@lists.freedesktop.org, Sean Paul <sean@poorly.run>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Dmitry Baryshkov <lumag@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: display/msm/gmu: Document Adreno 829
 GMU
Message-ID: <179616641742.476150.1552662662122209039.robh@kernel.org>
References: <20261120-molokai-a829-v2-0-c63c268d5ab3@yahoo.com>
 <20261120-molokai-a829-v2-1-c63c268d5ab3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-molokai-a829-v2-1-c63c268d5ab3@yahoo.com>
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


On Fri, 20 Nov 2026 21:22:37 +0530, Venkat Yadlapati wrote:
> The GMU of the Adreno 829 found on the Qualcomm Molokai (SM8845) SoC uses
> the same registers and clocks as the Adreno 840 one.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/display/msm/gmu.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

