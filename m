Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC7B60A261F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMQ+irVp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10FDB10FC95;
	Tue,  8 Dec 2026 16:06:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50D4B10FC95
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:06:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 09D7F436A8;
 Tue,  8 Dec 2026 16:06:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FEF31F0092B;
 Tue,  8 Dec 2026 16:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745983;
 bh=Pqncd7F0qh9AB3oDEoA09FqvU71ioMrbmIciQe1FrjY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=QMQ+irVpdQO/ygFumaDypBxi7c24WHmuh7PbRSTH3/8DaUvx28tNy5EAerbsTJWGX
 WPxi0yKu5NoyUp3xTsQkZY0149nSLWqRp19iE0coidILT3xo0UPqajcvo+lDFWPMzF
 0w+hUbpxlUdKNq0JXT+XfQQH1mv92pyRXmHxRkFWK1rvdxsB66Vf7EADUtZIbZwanv
 ounmO1ZbInOV7RDcTQVu/1PeZxOwcGiKb8z67cGc97ebuBHmqIgvpB7v8yw7h99TVh
 4SNX9OSAi1sBlv4YnRnr/saFy+4pA9ABSSUgKEBZXNIf2ArTNznQaXl+D75sPjwTIM
 8qpi6Li7hhy2g==
Date: Tue, 8 Dec 2026 10:06:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2
 labels
Message-ID: <179674598163.434673.12852499156610406274.robh@kernel.org>
References: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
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


On Tue, 01 Dec 2026 17:02:19 +0800, Shawn Guo wrote:
> Nord has three ADSP instances. Add labels for adsp1 and adsp2.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Applied, thanks!

