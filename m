Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2F4606A332
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=yzu0E4nu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 811D810E953;
	Wed, 16 Dec 2026 13:29:26 +0000 (UTC)
Received: from send277.i.mail.ru (send277.i.mail.ru [95.163.59.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7F0010ECA8;
 Wed, 16 Dec 2026 13:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
 X-Cloud-Ids:Disposition-Notification-To;
 bh=lSWvCmvnHl6eErT+EaR/r+LbilRKpANjuHT9Fa2juxM=; t=1797427760; x=1797517760; 
 b=yzu0E4nuOOvlRKoUqueq4BbJBp5JopZ6AnQz/kZfq+10kxAvfUPMa8NV0XQ5FZiTns4LRB87NRg
 Rs2flb9/jCfQ4+gWHPTf7ThM/uvBug902dxVKeieq5c/+g+pQVFzkEa2qRu1S66NtBTIKLpvpPsKV
 r+iRiU0FP/ikY/0Behk77iCa12lQCNbDjTjrqlbl3XPsKiWENcrnNMiKL6WbAUfjPxPQUqn+SqJPN
 RpQAsRQA51C94Gl8SwZaAAKTKRKTUCjiELWU1U9fr8/+CbqjNwYg+FAJdR3XEdxqgrjSqxamkx+2j
 yED6TGNmhBox2NYxpjAjJxZFtTIpgqKcwwvg==;
Received: by exim-smtp-bb7b48ccf-bhj42 with esmtpa (envelope-from
 <s.mavlenkov@mail.ru>)
 id 1xdp4H-000000007ax-28gM; Wed, 16 Dec 2026 16:29:17 +0300
From: bitey <s.mavlenkov@mail.ru>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Patrik Jakobsson <pjakobsson@suse.de>,
 bitey <s.mavlenkov@mail.ru>
Subject: [PATCH v7 0/2] drm/i915/display: Add quirk for unreliable link status
 on CH7511
Date: Wed, 16 Dec 2026 16:28:55 +0300
Message-ID: <20261216132857.10189-1-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215210122.12329-1-s.mavlenkov@mail.ru>
References: <20261215210122.12329-1-s.mavlenkov@mail.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Authentication-Results: exim-smtp-bb7b48ccf-bhj42;
 auth=pass smtp.auth=s.mavlenkov@mail.ru
 smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD9235A4BBBA87F040999658E78619E54989F3ECAA67C3896BC182A05F538085040D2498E7BDF327C223DE06ABAFEAF670546624DCA1CE2F435053AF25F80988F9211835EED5C149C5A
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7544B1CCE26E01C74EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566E348064C9C6942FC40D38930BAB94B9EEF57F7AAB7118D63C8B72CD564827D328EEF46B7454FC60B9742502CCDD46D0D78444BBB7636F62AF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0565C7A4E90E531F78941B15DA834481F9449624AB7ADAF372E808ACE2090B5E14AD6D5ED66289B5259CC434672EE63711DD303D21008E298D5E8D9A59859A8B6B372FE9A2E580EFC725E5C173C3A84C360781E301B93023135872C767BF85DA2F004C90652538430E4A6367B16DE6309
X-C1DE0DAB: 0D63561A33F958A580060330D4B102195002B1117B3ED6965AD8C507DC06FBC81BDDAE3D1EA49BEAC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD67B9C6E70FBE8DD8B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF5077CE9183022092A84EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6590EBCF9ABD8EF9A29488E1406872D8CD006448F0C54604C4F4A9D47E1013FB7A0E29BD13AD3A4A4F8B8341EE9D5BE9A0A303A3593A770887D5A008DE6DC61116F4B950EEBFA7034EB52EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWIuxt1fBp6zPnNR0l9D9uPM=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B313775249AEA4251026713FC042F0304CAFBCD478380682FC9EF3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
X-Mras: Ok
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Address the Sashiko review of patch 1/2: publish the DPCD quirks mask
with a single store instead of zeroing it first, and add the Fixes tag.
Patch 2/2 still relies on 1/2: the CH7511 quirk matches hotpluggable
sinks, and without the reset it would stick to whatever is plugged into
the connector afterwards.

Changes since v6:
- 1/2: Collect the quirks in a local mask and publish it with
  WRITE_ONCE(), and read it with READ_ONCE(). Zeroing the mask before
  matching the quirk table opened a window in which the lockless reader
  on the AUX transfer path could miss an active quirk (Sashiko)
- 1/2: Add Fixes tag (Sashiko)
- 2/2: Adapt the hook to the new signature, no functional change

Changes since v5:
- Split the intel_dp->quirks.mask reset to a separate patch and removed
  the comment above it (Jani)
- Rebased on top of v7.4-rc7

History:

v5:
- Rename the quirk to QUIRK_DP_LINK_STATUS_UNRELIABLE and drop the
  commit subject mention of the interlane align bit, since the quirk
  now covers the whole link status (Sashiko)
- Skip the link status check entirely for quirked sinks instead of
  synthesizing link status bits (Sashiko)
- Clear intel_dp->quirks.mask before scanning the quirk table to
  prevent stale quirks from a previously connected sink and repeated
  quirk messages on connector re-detection (Sashiko)
- Use drm_info_once() for the quirk message (Sashiko)

v4:
- Also force the per-lane status bits (CR_DONE / CHANNEL_EQ_DONE /
  SYMBOL_LOCKED). On Ivy Bridge the CH7511 zeroes the entire lane
  status registers after training (ln0_1 = ln2_3 = 0x00), so forcing
  only the INTERLANE_ALIGN_DONE bit is not enough to stop the retrain
  loop.
- Rebased on top of v7.3

v3:
- Match on all devices with a CH7511, instead of only VLV
- Rebased on top of drm-tip
- Additional "Closes" tag


bitey (2):
  drm/i915/display: Reset DPCD quirks on re-detection
  drm/i915/display: Add quirk for unreliable link status on CH7511

 .../drm/i915/display/intel_dp_link_training.c | 12 +++++
 drivers/gpu/drm/i915/display/intel_quirks.c   | 46 ++++++++++++++-----
 drivers/gpu/drm/i915/display/intel_quirks.h   |  1 +
 3 files changed, 48 insertions(+), 11 deletions(-)

-- 
2.56.1

