Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE801606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1AjnZ1fa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3809910E7D6;
	Sun, 20 Dec 2026 11:26:26 +0000 (UTC)
X-Greylist: delayed 820 seconds by postgrey-1.36 at gabe;
 Sun, 20 Dec 2026 11:26:19 UTC
Received: from flow-b7-smtp.messagingengine.com
 (flow-b7-smtp.messagingengine.com [202.12.124.142])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B338610E7D6
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 11:26:19 +0000 (UTC)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailflow.stl.internal (Postfix) with ESMTP id C045D1300144;
 Sun, 20 Dec 2026 06:12:37 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
 by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 06:12:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797765157; x=
 1797768757; bh=7EZVIog2NMKFHw0X1+mrsOt9NJ5WpfGoemHtw7YySls=; b=1
 AjnZ1fa2bH9i3F4vGfxO/rBYsO86JOWhezsjZOiHO2AaIs8Ya9hgPKMS0asrbMkH
 p197PJzkLCr1F6Rea474dW2pF6IRto9qCyPQfAded5aLFlc/jXnjTfVp8eQRlsT/
 WKYjv3p+/VGNro7tS7clv/wk8Zr5O3vj1H3xjtTpxVzPCMxmjAWH8bWNJQDv99zM
 xQ5S+upy8a8XmGbzcQCTK720mhPnRG89u3S1yD820SMLZ+X8UxyLaq8iuRfdY8j9
 6R08xaqayRHI9xO7Gk0HOKrKVeY/f7DfZCVwyLONhgSCiJAxtmc/JYGSLaVyS93d
 /spybWBFmza74F3P6Lh2w==
X-ME-Sender: <xms:H7gna61vtciKxlBfpMSApjAC_zrKUQqIonaUYBnoIcqfZ4CPuijKIQ>
 <xme:H7gna37OoEy4rfDhS-26kPqyEA4p7hPsZ8iLovzmFK1fmCO9oPxHbAfSDVI8Jdu2b
 mD2t4xFTyVquOlemjFnlaNPeq8zUCM3i7bx_tnXoHkB6eLNknQ3M9nR>
X-ME-Proxy-Cause: dmFkZTEbIdF/yNq6IRo4GFvlSyjamkws96rXgOGgFgIZy0kLX76KesTeYlo4i2VdLBApcz
 nXZYeZ17gwJxn6nZVZ+m/U4vxruYA++xWdBKfpvxpdsczOtpSKd45pTppsqde0XQ9rW7AH
 djaDtje328GJCESp2NQ3ftBfzf4B0jwUdnw+ebZfTdMj29wrHdMn2Xtcfxb2ij0eQEkQsg
 Xi4sV9WmGcp6zgDp9CnWr7TJ6DvubqH5ueeEVE+8vQrd/SXjU8dLaErwZigB1M5rRJK3Zs
 IVsxUvmNA9WJ6CfR9Q7ZaxXmimhxutnIIwSUi6X7Ij2CWhBqVIavUUsepGl5IpzJrdcjHK
 mF3PA+EQx8A1XN0Zp83hoe8K0jUS42vLT+y8na30xP4XeryA2kiciWA4rEh8+RV1Rqpvw8
 OOiYJf/6/h4KEuRayRBbof5NX6tq9qx83xwxhiVtv8npOHSGmH9QYWtABTyMftbG2zSWOA
 WaX0yB4pbk/nP6r2/PwklIH43Y/pe6z4BIFPxRfECYHk7/qnx93FNbrEh1VsmC0R/HKPsM
 v/IfRW3arnQUzOfhwcsJhgeANX6RrfeJgXOgjI30e2nllFZ83FpY2BH1IDcLX7HyOz83Jy
 JAwbczZIYbPXTvNKw5xZrB8zZeQGQJ7YYCvCGoftUQ3eMHa8q0orSbpYrKbw
X-ME-Proxy: <xmx:Irgna5hVo-F4apVqWvTwEYkUvkKOdSkKpeqY9WhTucHY1oxvDFcLZw>
 <xmx:Irgna8SHCuyfhmIZCFOxB8pV5Q6pcN5RBl78nw0-abFzQ9SCriX2lA>
 <xmx:IrgnayYqdA6YESUDJCUepwmify-IOq9dwlAsUzjWChuaiYzaJN6OTg>
 <xmx:IrgnaxTpQEt__s9bVZ-HOrmQFSUvYs06p2_MVYyB43orS-V9tnoctQ>
 <xmx:JLgna6Mj062y6q74LThDRe1eZsXxgSxxpq0z6G884I0QFSTWDDJDlSpC>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id 9A92FF8009C; Sun, 20 Dec 2026 06:12:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AydJSpdvl4Ys
Date: Sun, 20 Dec 2026 12:12:11 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "kernel test robot" <lkp@intel.com>, "Greg Ungerer" <gerg@linux-m68k.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 uclinux-dev@uclinux.org, "Thierry Reding" <thierry.reding@kernel.org>,
 "Mikko Perttunen" <mperttunen@nvidia.com>,
 "Jonathan Hunter" <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Message-Id: <d089f4b4-e3a4-49b8-93ee-a85ae3b319d8@app.fastmail.com>
In-Reply-To: <20261220020709.dGP4erfO-lkp@intel.com>
References: <20261220020709.dGP4erfO-lkp@intel.com>
Subject: Re: [gerg-m68knommu:dt 7/21] drivers/gpu/drm/tegra/hdmi.h:122:9:
 warning: 'ACR_ENABLE' redefined
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CC Tegra

On Sun, Dec 20, 2026, at 02:11, kernel test robot wrote:
> tree:   
> https://git.kernel.org/pub/scm/linux/kernel/git/gerg/m68knommu.git dt
> head:   025b3142940d444f882500dc0bd514fb1e8ee1f7
> commit: a657e594b53c8c60d41b339c3441011d3bb105dc [7/21] m68k: coldfire: 
> enable common clock framework
> config: m68k-randconfig-2200-20261220 
> (https://download.01.org/0day-ci/archive/20261220/20261220020709.dGP4erfO-lkp@intel.com/config)
> compiler: m68k-linux-gcc (GCC) 15.3.0
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): 
> (https://download.01.org/0day-ci/archive/20261220/20261220020709.dGP4erfO-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new 
> version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: 
> https://lore.kernel.org/oe-kbuild-all/20261220020709.dGP4erfO-lkp@intel.com/
>
> All warnings (new ones prefixed by >>):
>
>    In file included from drivers/gpu/drm/tegra/hdmi.c:36:
>>> drivers/gpu/drm/tegra/hdmi.h:122:9: warning: 'ACR_ENABLE' redefined
>      122 | #define ACR_ENABLE         (1 << 31)
>          |         ^~~~~~~~~~
>    In file included from arch/m68k/include/asm/m5206sim.h:20,
>                     from arch/m68k/include/asm/mcfsim.h:21,
>                     from arch/m68k/include/asm/io_no.h:35,
>                     from arch/m68k/include/asm/io.h:6,
>                     from include/linux/io.h:12,
>                     from include/linux/irq.h:20,
>                     from include/asm-generic/hardirq.h:17,
>                     from ./arch/m68k/include/generated/asm/hardirq.h:1,
>                     from include/linux/hardirq.h:11,
>                     from include/linux/interrupt.h:11,
>                     from include/linux/kernel_stat.h:8,
>                     from include/linux/cgroup.h:27,
>                     from include/linux/memcontrol.h:13,
>                     from include/linux/swap.h:9,
>                     from include/linux/suspend.h:5,
>                     from include/linux/regulator/consumer.h:35,
>                     from drivers/gpu/drm/tegra/hdmi.c:17:
>    arch/m68k/include/asm/m52xxacr.h:47:9: note: this is the location of 
> the previous definition
>       47 | #define ACR_ENABLE      0x00008000      /* Enable this ACR */
>          |         ^~~~~~~~~~
>
>
> vim +/ACR_ENABLE +122 drivers/gpu/drm/tegra/hdmi.h
>
> edec4af4c3d6d22 Thierry Reding 2012-11-15  119  
> edec4af4c3d6d22 Thierry Reding 2012-11-15  120  #define 
> ACR_SUBPACK_CTS(x) (((x) & 0xffffff) << 8)
> edec4af4c3d6d22 Thierry Reding 2012-11-15  121  #define 
> ACR_SUBPACK_N(x)   (((x) & 0xffffff) << 0)
> edec4af4c3d6d22 Thierry Reding 2012-11-15 @122  #define ACR_ENABLE      
>    (1 << 31)
> edec4af4c3d6d22 Thierry Reding 2012-11-15  123  
>
> :::::: The code at line 122 was first introduced by commit
> :::::: edec4af4c3d6d225578290a9acc38c78147df55b drm: tegra: Add HDMI support
>
> :::::: TO: Thierry Reding <thierry.reding@avionic-design.de>
> :::::: CC: Dave Airlie <airlied@redhat.com>
>
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
