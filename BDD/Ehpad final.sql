SELECT 
    COUNT(*) FILTER (
        WHERE COALESCE(NULLIF(TRIM(revtotalfiscal), ''), '0')::numeric > 0 
        AND (COALESCE(NULLIF(TRIM(popjeunes6579), ''), '0')::numeric > 0 OR COALESCE(NULLIF(TRIM(popages80plus), ''), '0')::numeric > 0)
    ) AS communes_completes_insee_et_ircom,
    
    COUNT(*) FILTER (
        WHERE COALESCE(NULLIF(TRIM(revtotalfiscal), ''), '0')::numeric = 0 
        AND (COALESCE(NULLIF(TRIM(popjeunes6579), ''), '0')::numeric > 0 OR COALESCE(NULLIF(TRIM(popages80plus), ''), '0')::numeric > 0)
    ) AS communes_uniquement_insee,
    
    COUNT(*) FILTER (
        WHERE COALESCE(NULLIF(TRIM(revtotalfiscal), ''), '0')::numeric > 0 
        AND COALESCE(NULLIF(TRIM(popjeunes6579), ''), '0')::numeric = 0 
        AND COALESCE(NULLIF(TRIM(popages80plus), ''), '0')::numeric = 0
    ) AS communes_uniquement_ircom
FROM public.factpoprevenu;