Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE83606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AOmRrWsA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E144C1131B1;
	Fri, 11 Dec 2026 08:00:58 +0000 (UTC)
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com
 [162.62.57.252])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35F4310E2E1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796923823; bh=Z8NNUEDOQXP/o6GIARFTO2ADfWkIChTYiIkxJRryCtQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AOmRrWsAmj0UV68SDMqFRPZxwsCyIGoBwspVxHN2zHIOpvb5TIFXEjgoJ/AeKom2t
 hlq4IkduDc4A0E08ke6mIfz1+tV0xGbVmTypB0qWzWZrAbfQwKocTzROWKRQYTDjqo
 FTqGX37rY2ZEcVtPJb1UwjRoaQKvG5BHSFHyO3EQ=
Received: from aosc-gaokun3.lan ([113.200.136.234])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id 793A5EB8; Fri, 11 Dec 2026 01:30:19 +0800
X-QQ-mid: xmsmtpt1796923819tysrj8k8m
Message-ID: <tencent_F403E8FA6FCEA84925E3B6BC4B8ABF10C309@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X4fnIIPYZ1r1c5ZS8Gur/EV8Yutlw8865SVuUphlK06PhzbHHbP
 /iz1j1kjpC95mWVLKn3Tv094BLdeiddQwdw+DW1IHM6NtNzjTgqjpqLDhhD2W0M+X36nZxkc3QxS
 1P7LnjAZpfbo3rDmG2TacKiQMTNHyhcqEXSgPClg/wj7X/vt1qhJdpKRtc3vrx74zUy3vbkcyicF
 8wGAsS7NvyZAEKUczF7Xo5bxCNnbcaxRLSFaR594XW79+YGWbSCPLFY6KWBhiIb+sWlSarnruU/h
 0FKxE89QpHg63ZYUcRH2sLaUJIEEWUDrbSnRD+ffR42z/qJkbRaSpPWbjPMOwF4NSbgfxKRitCBO
 U/DZOD1X2KmsT/6oEkH/l949o7gxdQMIJiWbebxjH3AYkIHkJlbIt/WXuMdRBz4bsj5mDA9m8rem
 Ho8PjJd6/xUa6mFYRl/CaboYyFUmJd8NVSrJXyhht5onQ0XlTbijpgR2OSBW/pbWRlTbsQqmGsIJ
 WhLfVyl3GFrIphUThGnil9e5V3pVkaDnLah0PEc7JO+6Tssql25QqyIF36Ccq6G4dzTd09M4OxxR
 L36LfsOd8ucE5B3iUINJQR3PTHdN4ME/ToKw9b+UXOt1kDRueCdslCNMW7Ekjf5BNTIf+ZgP2z3E
 4v/7Ft5QxyksxqMHQP/12ru20AC+nimtSuqFE4WdYzCFRsCB+Z6U6Bp074R+kRDhoJa/+MwtE3/D
 w0flWzbdsSE5uWIRsZMLNa+I317j2NARrqApUx1cRQUEgXi36MNn6rscDaVdWyPU/zbAwXVkYF3m
 Yx1x2cNB7aM16JVqIfw9Q4kFgMTS3NXRoZEcazJVvnqEUhaBQiC1lkognt36eC35RvwpGvaLPmpl
 l/AALurAKZMKJFbFspEhFvvGjAg733SWIYmW7JLYKYPJWMhXbx1mIfrCfxmqiQp7Da7I+6PCImaC
 G5NbZKJN0DYrGcqpsFvY5qtiDtZ4iXxALxNVFSz4JpsC79PFoJ3FWyVdVZrbcf2QrhbWNgLCtBh5
 s3lAB3xsAhITZPwn0C0WVC19DE3oTugMpuiWRq5tpNorD4otJWn3mR6AKXEB3QHRLHZ8pBhUoyuj
 ulYchGt2mvgRLcHYRu9iiLqCb9NFEIBUVnQG/4
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Gray David <3059305632@qq.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Andrey Derkach <gabin278@gmail.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
Date: Fri, 11 Dec 2026 01:30:20 +0800
X-OQ-MSGID: <20261210173020.7402-1-3059305632@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com>
 <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shawn, Andrey, Loic,

On Thu, Dec 10, 2026 at 11:09:52PM +0800, Shawn Guo wrote:
> I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
> that goes one step further and needs no reference at all. The channel is
> only needed for soc_data->sid_pos, to strip the SID bits off
> buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
> in the buffer and passes it to the DMA API directly, so the dma-buf ops
> touch neither the fastrpc_user nor the channel.

Thanks for the catch on the fl->maps reference cycle! Saving the raw
dma_handle in struct fastrpc_buf is indeed much cleaner than holding a
fastrpc_user reference from the exported dma-buf.

Please drop my patch ("misc: fastrpc: hold fastrpc_user reference for
exported dma_buf") in favor of Shawn's version [1].

I tested Shawn's patch [1] on SC8280XP (Huawei MateBook E Go) with both a
10x deterministic dma-buf outliving-fd UAF reproducer (0 oops) and 5x
consecutive CDSP runs (MemAvailable stayed flat at ~11930 MB, no per-PD
leak):

Tested-by: Gray David <3059305632@qq.com>

[1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/

Thanks,
Gray

