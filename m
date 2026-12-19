Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7585A606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=RfVT1ZQu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0BA710EB84;
	Sat, 19 Dec 2026 15:21:33 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0F3210EB84;
 Sat, 19 Dec 2026 15:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject
 :Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=s8glJvA8qCeFv5bPAceQIJveF8oiH8DbrDGFYDNVp7E=; b=RfVT1ZQuAOrFWaBWlatdYnPL7a
 ZNHWMTunIrrGcyUbHGWRj5IEHLSK5OgIN/3GeXLsEPFXWrJb9/oMgJ+qijUI73ymtzNdxq3vS4IAH
 HuIQvqpxynREFXD+jUZigc9csA3CqVW+A/gxRWxN64So+36gUZydw4Z76CxDNRV+gOA3ln+/WCaxR
 3uR0PAxoQVIv8fd34g7u3g/uKlUWsM2iR3nsM4y0pDHw+SaAPAEpi53qFD7yM2qCWlsFPbIP/TPJg
 1BNLVATTgOBjPCoI2B6or1ILEhlUjacxUHoY3xIUjf9dQXSgAF6H6lm3EzyJBlz2y6vAMV0DQ/kjY
 0ZTSwfzQ==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xewFR-00000001ktq-3noZ; Sat, 19 Dec 2026 15:21:25 +0000
Date: Sat, 19 Dec 2026 10:21:24 -0500
From: Ward Vandewege <ward@jhvc.com>
To: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 badal.nilawar@intel.com, daniele.ceraolospurio@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com
Subject: Re: [PATCH] drm/i915/gsc: re-enable GSCCS idle messaging on reset
 and S3 resume
Message-ID: <ayag9I8duURFKpbc@countzero.vandewege.net>
References: <20261213230650.8363-1-ward@jhvc.com>
 <1522be42-dce9-4e36-8b7b-bdde1826e277@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1522be42-dce9-4e36-8b7b-bdde1826e277@intel.com>
X-URL: http://jhvc.com/
User-Agent: Mutt/2.2.13 (2024-03-09)
X-detected-kernel: by mail.pong.be: No match
X-Clacks-Overhead: GNU Terry Pratchett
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:26:45AM -0800, Belgaumkar, Vinay wrote:
> > diff --git a/drivers/gpu/drm/i915/gt/intel_workarounds.c b/drivers/gpu/drm/i915/gt/intel_workarounds.c
> > index a2f00fc8589d..86b4df3ec725 100644
> > --- a/drivers/gpu/drm/i915/gt/intel_workarounds.c
> > +++ b/drivers/gpu/drm/i915/gt/intel_workarounds.c
> > @@ -2227,6 +2227,17 @@ engine_fake_wa_init(struct intel_engine_cs *engine, struct i915_wa_list *wal)
> >   				    CMD_CCTL_MOCS_MASK,
> >   				    CMD_CCTL_MOCS_OVERRIDE(mocs_w, mocs_r));
> >   	}
> > +
> > +	/*
> > +	 * To allow the GSC engine to go idle on MTL we need to enable
> > +	 * idle messaging and set the hysteresis value (0xA = 5us as
> > +	 * recommended in spec). Program these via the engine WA list so
> > +	 * they are re-applied across engine resets and S3 resume.
> > +	 */
> > +	if (MEDIA_VER(engine->i915) >= 13 && engine->id == GSC0) {
> > +		wa_masked_dis(wal, RC_PSMI_CTRL_GSCCS, IDLE_MSG_DISABLE);
> > +		wa_write_clr_set(wal, PWRCTX_MAXCNT_GSCCS, IDLE_TIME_MASK, 0xA);
> > +	}
> 
> Thanks for the patch. This is not a WA, so does not feel appropriate to move
> the programming here. We can keep the call in engine_init__pm() as is and
> just call additionally from intel_engine_resume() as well. That should fix
> the S3 path (we will need to make intel_gsc_idle_msg_enable() non static).
> We don't need to worry about the runtime D3Cold path, I believe.

Thanks for the review! I just sent v2 keeping intel_gsc_idle_msg_enable() in
intel_engine_pm.c, exporting it, and calling it from intel_engine_resume().

Thanks,
Ward.
