Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86C1606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2BMyQUK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45F1810E439;
	Mon,  7 Dec 2026 00:37:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7376210E439
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:37:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2A09C40972;
 Mon,  7 Dec 2026 00:37:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E9A1F00936;
 Mon,  7 Dec 2026 00:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796603842;
 bh=y/FnIK64LaLhqe67JJNgfYHVLW6Rx2LI1sFGlk4pnDs=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Q2BMyQUKxZrZsBVEnkH4B4OaqGlwUNQkRtiNWJosHOpbuW0p+3Y2ogB8q2YHLZds8
 /Mpmkke4rh/ZCO9UrKwMgPL7nz4hi10XUxbSrldbqNisiNAv9zoaQSQYE8U49HxLx9
 ilqSY3B7AT6zCP8HpPJGfifQvns2mhHXPAfuIbJ06HQqR7vguwgZV2nTbWNXZj/RXw
 w0QBET0jUqh8uHyts/NfKrA0oATclqvVaEv4EfsVQWk8RQxWAjk1KTO23RpmObRZwH
 MNuz9vGokXkcB9xJhM5KWw9dlx7k9JS2w5M6mQVetRMnWqAyyA8nvc5N8xh/Oox27e
 FbFsLbh/iWS2A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC] gpu: host1x: validate the firewall source mapping
From: Thierry Reding <thierry.reding@kernel.org>
To: Slavin Liu <bolin.liu@seu.edu.cn>
Cc: thierry.reding@kernel.org, mperttunen@nvidia.com, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260911060933.94619-1-bolin.liu@seu.edu.cn>
References: <20260911060933.94619-1-bolin.liu@seu.edu.cn>
Date: Mon, 07 Dec 2026 01:37:13 +0100
Message-Id: <179660383363.311732.1675135110478937615.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=980; i=treding@nvidia.com;
 h=from:subject:message-id; bh=XcYagWgMuTXg7lB5092ed5AtEKZBpMrcNlNRdPqwIJ8=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFf+8tMA01sw0Vah5yD0GXkOow5AgoYs73Kq80
 ufmENjt4FCJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxX/vAAKCRDdI6zXfz6z
 oQnaEAC854jIImp0funA+vATaifWXDGg18eV3/CSnrM4NCs3qsottV+fdZqveBwWPEAikzbX/1U
 hXzhKdsuFgNecKt8dLoi99NB1V5HUvHPvDw7cQckmZXK/tE8+Ld/PlBrpbCTodiCybrqv767LL5
 KHxHRo7sj/JBcX5ot+r2c93u+Dsq9wMRWgK2DcQfnEd1rkIk1PzBNlc3JSbKlVc1nzYrRc+Snei
 QaDFA3691GnVHI9R+eqWLfPd3CbC/Taya1+7qOoTq4BIpdTfM+RQNbth66I+/MmPHPDavcbhYMj
 1gjyzh9MCcfYPKD38QQABz9T721v3uKDWbKtO2MnACeZ0Q+sf8w3f7wk3Rz+IfU9yYhQbRpPUJO
 fDu4TAatxljW4l2m/BACw/oXYQsY49LX3GSAF2Z4f65IqIbNWXzSid7ssqWSU3ax3fRkEQ8W1Pf
 WixBZzyTB4Oeved/SDm3CUSgMqt6wX3k8zqrj3YGXl60JXYFQq0cCOVFVRyyJxpqtk3yEoIsgx+
 WhfVXyqL2JFGveh6Db7UeCoXWEXOdP0A3M+Qeb6N3kjZpMIMogGZ2EDqPz0lPQUU2XyBxp/KPbi
 bPBO1fPnzt2aIbyELItjmjLSQiP4OqTLTFqLsL1tb2Gf+hp05K/9/vijDBdxCbrDr8B3Oe78Jv1
 QdpXSbcfHFr++8g==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> DMA pinning and CPU mapping are independent operations. Reject an
> ERR_PTR or NULL source mapping before copying gather commands. Return
> the mapping error through the existing job-pin unwind path.
> 
> Detected by static analysis and reviewed with AI-assisted source auditing.
> 
> Fixes: 3800391db1b2 ("drm/tegra: Add PRIME support")
> Assisted-by: LLM
> Signed-off-by: Slavin Liu <bolin.liu@seu.edu.cn>
>
> diff --git a/drivers/gpu/host1x/job.c b/drivers/gpu/host1x/job.c
> index 71411bc344bb..b8e7a2752cd5 100644
> --- a/drivers/gpu/host1x/job.c
> +++ b/drivers/gpu/host1x/job.c
> @@ -575,6 +575,10 @@ static inline int copy_gathers(struct device *host, struct host1x_job *job,
>  
>  		/* Copy the gather */
>  		gather = host1x_bo_mmap(g->bo);
> +		if (IS_ERR(gather))
> +			return PTR_ERR(gather);
> +		if (!gather)
> +			return -ENOMEM;

All implementation of this return either a valid pointer or an
error-code, never NULL.

Thierry

-- 

