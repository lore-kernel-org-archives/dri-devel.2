Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF46606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZocKW37a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E92B10E1B8;
	Wed, 30 Dec 2026 19:01:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4526010E1B8
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:01:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4159C60237;
 Wed, 30 Dec 2026 19:01:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A039D1F000DB;
 Wed, 30 Dec 2026 19:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798657307;
 bh=am1kFL7p17tLEW5vH/M1fcnta3zrhziO3dUOJpozl48=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ZocKW37aS1+fcZmdffbyHXRLdcSl9fYIAIdkwqCK64iIVQN9p+I6VAZN97rP5L40J
 xT/1V98S7Klt7KijILShzNBjOvI7gyn6G1YHYq3Ln4ET/Yu/daObP4QwUaDrwMuswX
 cfvgS8wXiStgwzfG/ApDVKKVJkQ5irII68X08fpJJlxMng8Bu30m/gCzfkQy3eSER+
 9hPuhLt3K9qOwQtVt/477ztp+XSHWfzK5ZKVxk53bOXx2hFCvQQf/pls6RASiynD0L
 HgCp30TML5zmqKS7u4pRWeODoSA3o7qIbiBIh/WvHT+2DTqaGjjPFb/ut293pDmjs3
 pDuB+erqJJwCw==
Date: Wed, 30 Dec 2026 13:01:45 -0600
From: Rob Herring <robh@kernel.org>
To: Suyuan Wang <shyckless@gmail.com>
Cc: tomeu@tomeuvizoso.net, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, ogabbay@kernel.org
Subject: Re: [PATCH] accel: ethosu: Add read fences for input buffers
Message-ID: <20261230190145.GA249558-robh@kernel.org>
References: <20261216-ethosu-read-fence-v1-1-95025a391d3e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-ethosu-read-fence-v1-1-95025a391d3e@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:40:41AM +0000, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> ethosu_acquire_object_fences() collects the implicit dependencies of
> every region BO, but ethosu_attach_object_fences() only adds the job's
> completion fence to the BOs of output regions:
> 
> 	for (i = 0; i < job->region_cnt; i++)
> 		if (info->output_region[job->region_bo_num[i]])
> 			dma_resv_add_fence(bos[i]->resv, fence, DMA_RESV_USAGE_WRITE);
> 
> A BO that is only used as an input gets no fence for the job. So
> DRM_IOCTL_ETHOSU_BO_WAIT can return before the job has finished reading
> it, and waiting for write access on an exported dma-buf does not wait
> for that read either. A later writer that relies on implicit
> synchronization can then overwrite the input while the NPU is still
> using it.
> 
> Add the fence to the other region BOs as well, with
> DMA_RESV_USAGE_READ. Space for one fence is already reserved for every
> region BO in ethosu_acquire_object_fences().
> 
> The same problem was fixed in the Rocket driver by commit 4d8cb7be620e
> ("accel/rocket: publish read fences for input buffers").
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=1). I don't have Ethos-U hardware.
> ---
>  drivers/accel/ethosu/ethosu_job.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)

Applied, thanks.
