Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0C960A5BD0
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceS9cBFt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D098E10E8C0;
	Fri,  4 Dec 2026 21:40:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A94A710EC9C;
 Fri,  4 Dec 2026 21:40:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D282261EE8;
 Fri,  4 Dec 2026 21:40:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F121F00A12;
 Fri,  4 Dec 2026 21:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796420425;
 bh=SerV2p1uZUec8JU+Kb5gHKalkcu7E6oyVUpKA0ATIX0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ceS9cBFteHc3jk6Yr4Rpm0RHcxi5ELHNwML4a/SAdwRpUujwnz2Vys+4kAkiXN1cM
 VT8yv66C9cUsLuLdqQ84Eq4NE5M9dQvqxWCHeKjs+rNTvrqLrTXqFc+YDX32xSUOvn
 Y7iN7LmE6DV3YGITO0bt39fFem7REYof8/EDfN5yn4LAPFQb+DCHVcHBH7wVcPymUk
 0Y91HE8GMU3RU9mzZX0gk9xujqAHCl82yBFWSfbjHA6G/qefrzujqqaTChC4ivYgJq
 Z2YNelunObRQpsXncI+65sL7tAUbYv+2n2tQwrCUqHWv5rsg+Jzt6bMn+LBX4lCCuQ
 hi6/HQ0LsLrSw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Demeter Barna <me@fromdisposition.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: (subset) [PATCH 0/5] SM8350 GPU: memory bandwidth vote and speed
 bins
Date: Fri,  4 Dec 2026 15:39:48 -0600
Message-ID: <179642032011.1328189.16604047526040007146.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 05 Nov 2026 13:29:59 +0000, Demeter Barna wrote:
> Two things are missing for the SM8350 GPU in mainline.
> 
> First, the GPU never votes for DDR bandwidth (patch 1). This fix stands
> alone and can be taken on its own.
> 
> Second, the GPU speed bins are not read, so every part runs up to
> 840 MHz: parts validated only up to 738 MHz run above their rating, and
> parts that support 900 MHz never get it (patches 2-5).
> 
> [...]

Applied, thanks!

[1/5] arm64: dts: qcom: sm8350: Vote the GPU memory bandwidth
      commit: 048a28a68999048482bb6834b61112592c472bfb

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
