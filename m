Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E977606A32D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RC+JlAwA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FCBC10F08E;
	Thu, 17 Dec 2026 21:46:00 +0000 (UTC)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5302110F08E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:45:53 +0000 (UTC)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-4b597558c4cso1685258b6e.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797543952; x=1798148752;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
 b=RC+JlAwAD7mIXA3pxczkl0O1fADzo4phRIO3zZmM/2tz8UnODRYYoxTkhl6/5k5EmG
 P499IuXsiwfvJpL3trkFJl2KIhirQQnU/SndWLD5nhUkVHIr5N1QKmZocQoH0XPCrLIT
 p1T5lHcOX2FvpfQAaAa1SU6mxK/qpRusAilcWlK11uuLFD5qV0zH29VWfY2KqZEXoPkc
 faJcR7hkoFHcDb4UeafettNRhfi4vNkWW3/ouRF8UOal6/DSUbWZ1PhAxBYbLCKatnxT
 +ZVtHqkp29LKsybJ52l2rwdSN8nZeeUMQN/ckPDdjlsirPVuvSF/1U90UjOI1cR9J/Zp
 n3rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543952; x=1798148752;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
 b=hmwOFgAB9UwPi5c+2dw1y4tVzi9PBGW3RyqmPKGWCvcTnkfDxGw5synX7zWTe272Bm
 QmqG+xdPTsYYAvLURdGhRWH2GXkIy0Kt0XxBljCiYG11OBeUxnhReHH0OMgyt0NXgVM9
 Dt9n6oioYEtLpyxs+ksQn+tHAjF3Q4Y4Yn5O+p6WYG46IppVB65wP7ANIAz2VTPcAe9o
 /WRSAkODqsKiX612+pxqf40ZzIh29owPeRkzqj0pald8eK3Yl3E6QnaGGMeaaZbMw9yG
 8xVnWJ2QQI06BoNIe7nnOo9lOoliqVHWaVJkW+BPLcAN391WsjLiQTQcGmO3/NWTA4CY
 Hweg==
X-Forwarded-Encrypted: i=1;
 AL+hErFE7JiQORZWSkYKP5qCTXHNwT/l8jRVmyTkVCfY53BSbdNuWrQ9RsmORDo9oQbI8jUTNwHvYPX1qnQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErZm3tcGiiFMo7JQtKPy92xmqRupX5tnFXyRf2LpHlP3EGv0Wv
 bZnE7B1MciOd3oithA89eLqHbEp3szGcLisOUaedzg7Xm+z/OUymxMJGWk0xszyelHF+fmyQfjB
 X8kl00efLJgi3t34ulv5oN+Cr7MhhHPS24g==
X-Received: from ilb21-n1.prod.google.com
 ([2002:a05:6e02:5315:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1fa:b0:582:4f94:d9ce with SMTP id
 5614622812f47-583c00d34a8mr105556b6e.35.1797543952146; 
 Thu, 17 Dec 2026 13:45:52 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:51 +0000
In-Reply-To: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214551.2086490-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Ryan,

On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
> I did have to clear it in a small bounded loop, because the pending PME=
=20
> doesn't raise an interrupt here. If Root Status is 00030009 on resume,=20
> clearing it once gives 00010009, the port's interrupt count doesn't=20
> change, and the port keeps waking up. Clearing it again fixes that.
>
> One question though: pci_pm_bridge_power_up_actions() only runs when=20
> resuming from D3cold. From D3hot, could this lose a PME that the port=20
> reports on behalf of a conventional PCI device? If that matters, would=20
> you limit this to D3cold if it were you?

On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
PME Status once lets hardware promote the queued PME into bit 16
immediately. Doing a small bounded loop under data->lock makes sense =E2=80=
=94
just re-check PCI_POSSIBLE_ERROR(rtsta) and
FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(port) on each
pass so a queued downstream PME isn't swallowed.

For D3hot vs D3cold: pci_pm_default_resume_early() already sets
port->current_state to PCI_D0 before pm->runtime_resume runs, so
pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
want to preserve conventional PCI PMEs from D3hot too, you could call
pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
after dropping data->lock (guarded by `if (port->subordinate)` since
RCECs also bind pcie_pme). It only touches non-PCIe children with
PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
async workqueue races.

Thanks,
Priyank
